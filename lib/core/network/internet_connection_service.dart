import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math' as math;

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/widgets.dart';

enum NetworkState { checking, connected, unstable, disconnected }

enum NetworkIssue { none, noInterface, noInternet, captivePortal }

/// Tunable thresholds for the reachability & stability algorithm.
class NetworkConfig {
  const NetworkConfig._();

  static const int pingIntervalSeconds = 30;
  static const List<int> recoveryBackoffSeconds = [2, 4, 6, 10, 15];
  static const int slowPingThresholdMs = 700;
  static const int slowDioThresholdMs = 2800;
  static const int maxSlowHits = 3;
  static const Duration slowHttpDecay = Duration(seconds: 30);
  static const int failuresBeforeDisconnect = 2;
  static const int requiredProbeSuccesses = 2;
  static const Duration probeTimeout = Duration(seconds: 4);
  static const Duration failureCheckDebounce = Duration(seconds: 3);
}

/// A single HTTPS endpoint used to verify real internet access.
class ProbeTarget {
  const ProbeTarget(this.uri, this.isValid);

  final Uri uri;

  /// Returns true when [statusCode] + [body] prove real internet reachability.
  final bool Function(int statusCode, String body) isValid;
}

enum ProbeOutcome { ok, portal, failed }

class ProbeResult {
  const ProbeResult.ok(this.latencyMs) : _outcome = ProbeOutcome.ok;

  const ProbeResult.portal() : _outcome = ProbeOutcome.portal, latencyMs = null;

  const ProbeResult.failed() : _outcome = ProbeOutcome.failed, latencyMs = null;

  final ProbeOutcome _outcome;

  /// Time to response headers in milliseconds (only set for [isOk]).
  final int? latencyMs;

  bool get isOk => _outcome == ProbeOutcome.ok;

  bool get isPortal => _outcome == ProbeOutcome.portal;

  bool get isFailed => _outcome == ProbeOutcome.failed;
}

class ProbeSummary {
  const ProbeSummary({
    required this.isSuccess,
    required this.issue,
    required this.results,
    this.latencyMs,
  });

  final bool isSuccess;
  final int? latencyMs;
  final NetworkIssue issue;
  final List<ProbeResult> results;
}

/// Runs strict HTTPS probes that prove real internet access, not just that a
/// network interface is up. A captive portal answers with a redirect or an
/// unexpected 2xx payload, which is classified as [NetworkIssue.captivePortal].
class ReachabilityProbe {
  ReachabilityProbe({
    List<ProbeTarget>? targets,
    HttpClient? httpClient,
    this.timeout = NetworkConfig.probeTimeout,
    this.requiredSuccesses = NetworkConfig.requiredProbeSuccesses,
  }) : targets = List<ProbeTarget>.unmodifiable(targets ?? defaultTargets),
       _client = httpClient ?? _createDefaultClient(timeout);

  static const int _maxBodyBytes = 4096;

  static final List<ProbeTarget> defaultTargets = [
    ProbeTarget(
      Uri.parse('https://cp.cloudflare.com/generate_204'),
      (statusCode, body) => statusCode == 204,
    ),
    ProbeTarget(
      Uri.parse('https://www.gstatic.com/generate_204'),
      (statusCode, body) => statusCode == 204,
    ),
    ProbeTarget(
      Uri.parse('https://captive.apple.com/hotspot-detect.html'),
      (statusCode, body) => statusCode == 200 && body.contains('Success'),
    ),
  ];

  final List<ProbeTarget> targets;
  final Duration timeout;
  final int requiredSuccesses;
  final HttpClient _client;

  int _primaryIndex = 0;

  /// Index of the fastest target from the last successful [runAll].
  int get primaryIndex => _primaryIndex;

  static HttpClient _createDefaultClient(Duration timeout) => HttpClient()
    ..connectionTimeout = timeout
    ..idleTimeout = const Duration(seconds: 30)
    ..userAgent = 'App-ReachabilityProbe/1.0';

  Future<ProbeResult> run(ProbeTarget target) async {
    final stopwatch = Stopwatch()..start();
    HttpClientRequest? request;
    try {
      request = (await _client.getUrl(target.uri).timeout(timeout))
        ..followRedirects = false
        ..headers.set(HttpHeaders.cacheControlHeader, 'no-cache');

      final response = await request.close().timeout(timeout);
      stopwatch.stop();
      final latencyMs = stopwatch.elapsedMilliseconds;
      final bytes = await _readBody(response).timeout(timeout);
      final body = utf8.decode(bytes, allowMalformed: true);
      final statusCode = response.statusCode;

      if (statusCode >= 300 && statusCode < 400) {
        return const ProbeResult.portal();
      }
      if (target.isValid(statusCode, body)) {
        return ProbeResult.ok(latencyMs);
      }
      if (statusCode >= 200 && statusCode < 300) {
        return const ProbeResult.portal();
      }
      return const ProbeResult.failed();
    } on Object catch (_) {
      try {
        request?.abort();
      } on Object catch (_) {
        // The request is already gone — nothing to clean up.
      }
      return const ProbeResult.failed();
    }
  }

  Future<ProbeResult> runPrimary() {
    if (targets.isEmpty) {
      return Future<ProbeResult>.value(const ProbeResult.failed());
    }
    return run(targets[_primaryIndex.clamp(0, targets.length - 1)]);
  }

  /// Runs every target in parallel and requires a consensus of
  /// [requiredSuccesses] before declaring the network online.
  Future<ProbeSummary> runAll() async {
    if (targets.isEmpty) {
      return const ProbeSummary(
        isSuccess: false,
        issue: NetworkIssue.noInternet,
        results: [],
      );
    }

    final results = await Future.wait(targets.map(run));

    final okLatencies = <int>[];
    var fastestIndex = _primaryIndex.clamp(0, targets.length - 1);
    int? fastestLatency;
    for (var i = 0; i < results.length; i++) {
      final result = results[i];
      final latency = result.latencyMs;
      if (!result.isOk || latency == null) continue;
      okLatencies.add(latency);
      if (fastestLatency == null || latency < fastestLatency) {
        fastestLatency = latency;
        fastestIndex = i;
      }
    }

    final needed = math.min(requiredSuccesses, targets.length);
    if (okLatencies.length >= needed) {
      _primaryIndex = fastestIndex;
      okLatencies.sort();
      final middle = okLatencies.length ~/ 2;
      final medianLatency = okLatencies.length.isOdd
          ? okLatencies[middle]
          : ((okLatencies[middle - 1] + okLatencies[middle]) / 2).round();
      return ProbeSummary(
        isSuccess: true,
        latencyMs: medianLatency,
        issue: NetworkIssue.none,
        results: results,
      );
    }

    final hasPortal = results.any((result) => result.isPortal);
    return ProbeSummary(
      isSuccess: false,
      issue: hasPortal ? NetworkIssue.captivePortal : NetworkIssue.noInternet,
      results: results,
    );
  }

  void close() => _client.close(force: true);

  Future<List<int>> _readBody(HttpClientResponse response) async {
    final bytes = <int>[];
    await for (final chunk in response) {
      final remaining = _maxBodyBytes - bytes.length;
      if (remaining <= 0) break;
      bytes.addAll(
        chunk.length > remaining ? chunk.sublist(0, remaining) : chunk,
      );
      if (bytes.length >= _maxBodyBytes) break;
    }
    return bytes;
  }
}

abstract interface class IInternetConnectionService {
  Stream<NetworkState> get stateStream;

  /// Fires strictly on the `disconnected` -> `connected` transition.
  Stream<void> get connectivityRestoredStream;

  Future<bool> hasConnection();

  Future<void> checkNow();

  NetworkState get currentState;

  NetworkIssue get lastIssue;

  bool get isStable;

  void reportLatency(int ms);

  void reportRequestFailure();

  void dispose();
}

class _ReachabilityOutcome {
  const _ReachabilityOutcome({
    required this.ok,
    this.issue = NetworkIssue.none,
    this.latencyMs,
  });

  final bool ok;
  final int? latencyMs;
  final NetworkIssue issue;
}

/// Single source of truth for real internet reachability.
///
/// Combines `connectivity_plus` interface events with multi-endpoint HTTPS
/// probes, latency stability tracking, exponential backoff while offline
/// (so data-balance top-ups are detected without any OS event), epoch guards
/// against stale in-flight checks, and app-lifecycle awareness.
class InternetConnectionService
    with WidgetsBindingObserver
    implements IInternetConnectionService {
  InternetConnectionService({
    ReachabilityProbe? probe,
    Connectivity? connectivity,
    this.pingChecker,
    bool registerObserver = true,
  }) : _probe = probe ?? ReachabilityProbe(),
       _connectivity = connectivity ?? Connectivity() {
    if (registerObserver) {
      try {
        WidgetsBinding.instance.addObserver(this);
      } on Object catch (_) {
        // Binding not initialized (unit tests) — lifecycle tracking disabled.
      }
    }
    _connectivitySubscription = _connectivity.onConnectivityChanged.listen(
      _listenToConnectivity,
      onError: (Object _) {},
    );
    unawaited(checkNow());
  }

  final ReachabilityProbe _probe;
  final Connectivity _connectivity;

  /// Optional injectable reachability check; defaults to [ReachabilityProbe].
  final Future<int?> Function()? pingChecker;

  final _stateController = StreamController<NetworkState>.broadcast();
  final _restoredController = StreamController<void>.broadcast();

  StreamSubscription<List<ConnectivityResult>>? _connectivitySubscription;
  Timer? _timer;
  Timer? _slowHttpDecayTimer;
  Timer? _failureDebounceTimer;

  NetworkState _currentState = NetworkState.checking;
  NetworkIssue _lastIssue = NetworkIssue.none;
  NetworkIssue _lastEmittedIssue = NetworkIssue.none;

  int _slowPingHits = 0;
  int _slowHttpHits = 0;
  DateTime? _lastSlowHttpAt;

  int _consecutiveFailures = 0;
  int _recoveryAttempt = 0;
  bool _forceConsensus = true;

  Future<void>? _inFlight;
  bool _recheck = false;
  int _epoch = 0;

  DateTime? _lastFailureCheckAt;

  bool _isBackground = false;
  bool _isDisposed = false;

  @override
  Stream<NetworkState> get stateStream => _stateController.stream;

  @override
  Stream<void> get connectivityRestoredStream => _restoredController.stream;

  @override
  NetworkState get currentState => _currentState;

  @override
  NetworkIssue get lastIssue => _lastIssue;

  @override
  bool get isStable => _currentState == NetworkState.connected;

  @override
  Future<bool> hasConnection() async {
    if (_currentState == NetworkState.checking) {
      await checkNow();
    }
    return _currentState == NetworkState.connected ||
        _currentState == NetworkState.unstable;
  }

  @override
  Future<void> checkNow() {
    if (_isDisposed) return Future<void>.value();
    return _inFlight ??= _runChecks().whenComplete(() => _inFlight = null);
  }

  Future<void> _runChecks() async {
    var completedEpoch = false;
    try {
      do {
        _recheck = false;
        completedEpoch = await _performCheck();
      } while (_recheck && !_isDisposed);
    } finally {
      if (completedEpoch) {
        _scheduleNext();
      }
    }
  }

  void _listenToConnectivity(List<ConnectivityResult> results) {
    if (_isDisposed) return;
    _epoch++;
    _forceConsensus = true;

    if (results.isEmpty || results.every((r) => r == ConnectivityResult.none)) {
      _recheck = false;
      _lastIssue = NetworkIssue.noInterface;
      _updateState(NetworkState.disconnected);
      _scheduleNext();
      return;
    }

    _recheck = true;
    if (!_isBackground) {
      unawaited(checkNow());
    }
  }

  /// Returns true when the check completed for the current epoch, i.e. it is
  /// safe to schedule the next tick.
  Future<bool> _performCheck() async {
    final startEpoch = _epoch;

    List<ConnectivityResult> results;
    try {
      results = await _connectivity.checkConnectivity();
    } on Object catch (_) {
      results = const <ConnectivityResult>[];
    }
    if (_isDisposed || _epoch != startEpoch) return false;

    if (results.isEmpty || results.every((r) => r == ConnectivityResult.none)) {
      _lastIssue = NetworkIssue.noInterface;
      _slowPingHits = 0;
      _consecutiveFailures = 0;
      _updateState(NetworkState.disconnected);
      return true;
    }

    final useFullCheck =
        _currentState == NetworkState.checking ||
        _currentState == NetworkState.disconnected ||
        _forceConsensus;

    final outcome = await _evaluateReachability(
      useFullCheck: useFullCheck,
      startEpoch: startEpoch,
    );
    if (_isDisposed || _epoch != startEpoch) return false;

    if (!outcome.ok) {
      _lastIssue = outcome.issue;
      _slowPingHits = 0;
      _consecutiveFailures++;

      final wasOnline =
          _currentState == NetworkState.connected ||
          _currentState == NetworkState.unstable;
      final requiredFailures = wasOnline
          ? NetworkConfig.failuresBeforeDisconnect
          : 1;
      if (_consecutiveFailures >= requiredFailures) {
        _updateState(NetworkState.disconnected);
      }
      return true;
    }

    _consecutiveFailures = 0;
    _forceConsensus = false;
    _lastIssue = NetworkIssue.none;
    _recoveryAttempt = 0;

    final latency = outcome.latencyMs;
    if (latency != null && latency >= NetworkConfig.slowPingThresholdMs) {
      _slowPingHits++;
    } else {
      _slowPingHits = 0;
    }
    _applyStability();
    return true;
  }

  Future<_ReachabilityOutcome> _evaluateReachability({
    required bool useFullCheck,
    required int startEpoch,
  }) async {
    final check = pingChecker;
    if (check != null) {
      int? latency;
      try {
        latency = await check();
      } on Object catch (_) {
        latency = null;
      }
      if (_isDisposed || _epoch != startEpoch) {
        return const _ReachabilityOutcome(ok: false);
      }
      return latency == null
          ? const _ReachabilityOutcome(
              ok: false,
              issue: NetworkIssue.noInternet,
            )
          : _ReachabilityOutcome(ok: true, latencyMs: latency);
    }

    if (!useFullCheck) {
      final primary = await _probe.runPrimary();
      if (_isDisposed || _epoch != startEpoch) {
        return const _ReachabilityOutcome(ok: false);
      }
      if (primary.isOk) {
        return _ReachabilityOutcome(ok: true, latencyMs: primary.latencyMs);
      }
      // A single endpoint failing is never enough to declare the app offline.
      return _summaryToOutcome(await _probe.runAll());
    }

    return _summaryToOutcome(await _probe.runAll());
  }

  _ReachabilityOutcome _summaryToOutcome(ProbeSummary summary) =>
      summary.isSuccess
      ? _ReachabilityOutcome(ok: true, latencyMs: summary.latencyMs)
      : _ReachabilityOutcome(ok: false, issue: summary.issue);

  void _applyStability() {
    if (_isDisposed) return;

    final lastSlowHttpAt = _lastSlowHttpAt;
    if (lastSlowHttpAt != null &&
        DateTime.now().difference(lastSlowHttpAt) >=
            NetworkConfig.slowHttpDecay) {
      _slowHttpHits = 0;
      _lastSlowHttpAt = null;
      _slowHttpDecayTimer?.cancel();
      _slowHttpDecayTimer = null;
    }

    final isUnstable =
        _slowPingHits >= NetworkConfig.maxSlowHits ||
        _slowHttpHits >= NetworkConfig.maxSlowHits;
    _updateState(isUnstable ? NetworkState.unstable : NetworkState.connected);
  }

  @override
  void reportLatency(int ms) {
    if (_isBackground || _isDisposed) return;
    if (_currentState == NetworkState.disconnected ||
        _currentState == NetworkState.checking) {
      return;
    }

    if (ms >= NetworkConfig.slowDioThresholdMs) {
      _slowHttpHits++;
      _lastSlowHttpAt = DateTime.now();
      _slowHttpDecayTimer?.cancel();
      _slowHttpDecayTimer = Timer(
        NetworkConfig.slowHttpDecay,
        _onSlowHttpDecayed,
      );
    } else {
      _slowHttpHits = 0;
      _lastSlowHttpAt = null;
      _slowHttpDecayTimer?.cancel();
      _slowHttpDecayTimer = null;
      if (_currentState == NetworkState.connected) {
        _scheduleNext();
      }
    }
    _applyStability();
  }

  void _onSlowHttpDecayed() {
    _slowHttpHits = 0;
    _lastSlowHttpAt = null;
    _slowHttpDecayTimer = null;
    _applyStability();
  }

  @override
  void reportRequestFailure() {
    if (_isBackground || _isDisposed) return;
    if (_currentState == NetworkState.disconnected) return;

    final now = DateTime.now();
    final lastCheck = _lastFailureCheckAt;
    if (lastCheck != null &&
        now.difference(lastCheck) < NetworkConfig.failureCheckDebounce) {
      return;
    }

    _lastFailureCheckAt = now;
    _failureDebounceTimer?.cancel();
    _failureDebounceTimer = Timer(NetworkConfig.failureCheckDebounce, () {
      _lastFailureCheckAt = null;
      _failureDebounceTimer = null;
    });
    _forceConsensus = true;
    unawaited(checkNow());
  }

  void _scheduleNext() {
    _cancelTimer();
    if (_isBackground || _isDisposed) return;

    final Duration delay;
    if (_currentState == NetworkState.disconnected) {
      const backoff = NetworkConfig.recoveryBackoffSeconds;
      delay = Duration(
        seconds: backoff[math.min(_recoveryAttempt, backoff.length - 1)],
      );
      _recoveryAttempt++;
    } else if (_consecutiveFailures > 0) {
      delay = const Duration(seconds: 1);
    } else {
      delay = const Duration(seconds: NetworkConfig.pingIntervalSeconds);
    }

    _timer = Timer(delay, () {
      if (!_isBackground && !_isDisposed) {
        unawaited(checkNow());
      }
    });
  }

  void _updateState(NetworkState nextState) {
    if (_isDisposed || _stateController.isClosed) return;

    if (_currentState == nextState) {
      // Re-emit so the banner can swap its issue-specific message immediately.
      if (nextState == NetworkState.disconnected &&
          _lastIssue != _lastEmittedIssue) {
        _lastEmittedIssue = _lastIssue;
        _stateController.add(nextState);
      }
      return;
    }

    final previousState = _currentState;
    _currentState = nextState;
    _lastEmittedIssue = _lastIssue;

    if (nextState == NetworkState.disconnected) {
      _slowPingHits = 0;
      _slowHttpHits = 0;
      _lastSlowHttpAt = null;
      _slowHttpDecayTimer?.cancel();
      _slowHttpDecayTimer = null;
      _recoveryAttempt = 0;
      _consecutiveFailures = 0;
      _forceConsensus = true;
    }

    _stateController.add(nextState);

    if (previousState == NetworkState.disconnected &&
        nextState == NetworkState.connected) {
      _restoredController.add(null);
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    switch (state) {
      case AppLifecycleState.paused:
      case AppLifecycleState.hidden:
        _isBackground = true;
        _cancelTimer();
      case AppLifecycleState.resumed:
        _isBackground = false;
        _forceConsensus = true;
        _recheck = true;
        unawaited(checkNow());
      case AppLifecycleState.inactive:
      case AppLifecycleState.detached:
        break;
    }
  }

  void _cancelTimer() {
    _timer?.cancel();
    _timer = null;
  }

  @override
  void dispose() {
    if (_isDisposed) return;
    _isDisposed = true;

    try {
      WidgetsBinding.instance.removeObserver(this);
    } on Object catch (_) {
      // Binding already torn down.
    }

    _cancelTimer();
    _slowHttpDecayTimer?.cancel();
    _slowHttpDecayTimer = null;
    _failureDebounceTimer?.cancel();
    _failureDebounceTimer = null;
    unawaited(_connectivitySubscription?.cancel());
    _connectivitySubscription = null;
    _probe.close();
    unawaited(_stateController.close());
    unawaited(_restoredController.close());
  }
}
