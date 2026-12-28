import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:fake_async/fake_async.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:m_kemet/core/network/internet_connection_service.dart';
import 'package:mocktail/mocktail.dart';

class _MockConnectivity extends Mock implements Connectivity {}

class _MockProbe extends Mock implements ReachabilityProbe {}

const _okSummary = ProbeSummary(
  isSuccess: true,
  latencyMs: 100,
  issue: NetworkIssue.none,
  results: [],
);

const _failSummary = ProbeSummary(
  isSuccess: false,
  issue: NetworkIssue.noInternet,
  results: [],
);

const _portalSummary = ProbeSummary(
  isSuccess: false,
  issue: NetworkIssue.captivePortal,
  results: [],
);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late _MockConnectivity connectivity;
  late _MockProbe probe;
  late StreamController<List<ConnectivityResult>> events;

  setUp(() {
    connectivity = _MockConnectivity();
    probe = _MockProbe();
    events = StreamController<List<ConnectivityResult>>.broadcast(sync: true);

    when(() => connectivity.onConnectivityChanged)
        .thenAnswer((_) => events.stream);
    when(() => connectivity.checkConnectivity())
        .thenAnswer((_) async => [ConnectivityResult.wifi]);
    when(() => probe.runPrimary())
        .thenAnswer((_) async => const ProbeResult.ok(100));
    when(() => probe.runAll()).thenAnswer((_) async => _okSummary);
  });

  tearDown(() async {
    await events.close();
  });

  InternetConnectionService createService({
    _MockConnectivity? mockConnectivity,
    Future<int?> Function()? pingChecker,
  }) {
    final service = InternetConnectionService(
      probe: probe,
      connectivity: mockConnectivity ?? connectivity,
      pingChecker: pingChecker,
      registerObserver: false,
    );
    return service;
  }

  test('no interface reports disconnected with noInterface', () {
    fakeAsync((async) {
      when(() => connectivity.checkConnectivity()).thenAnswer((_) async => []);

      final service = createService();
      async.flushMicrotasks();

      expect(service.currentState, NetworkState.disconnected);
      expect(service.lastIssue, NetworkIssue.noInterface);
      expect(service.isStable, isFalse);

      service.dispose();
      async.flushMicrotasks();
    });
  });

  test('interface up with failing probes reports noInternet', () {
    fakeAsync((async) {
      when(() => probe.runAll()).thenAnswer((_) async => _failSummary);

      final service = createService();
      async.flushMicrotasks();

      expect(service.currentState, NetworkState.disconnected);
      expect(service.lastIssue, NetworkIssue.noInternet);

      service.dispose();
      async.flushMicrotasks();
    });
  });

  test('interface up with portal probes reports captivePortal', () {
    fakeAsync((async) {
      when(() => probe.runAll()).thenAnswer((_) async => _portalSummary);

      final service = createService();
      async.flushMicrotasks();

      expect(service.currentState, NetworkState.disconnected);
      expect(service.lastIssue, NetworkIssue.captivePortal);

      service.dispose();
      async.flushMicrotasks();
    });
  });

  test('hysteresis: one failure keeps connected, the second disconnects', () {
    fakeAsync((async) {
      final service = createService();
      async.flushMicrotasks();
      expect(service.currentState, NetworkState.connected);

      when(() => probe.runAll()).thenAnswer((_) async => _failSummary);
      when(() => probe.runPrimary())
          .thenAnswer((_) async => const ProbeResult.failed());

      unawaited(service.checkNow());
      async.flushMicrotasks();
      expect(service.currentState, NetworkState.connected);

      async
        ..elapse(const Duration(seconds: 1))
        ..flushMicrotasks();
      expect(service.currentState, NetworkState.disconnected);
      expect(service.lastIssue, NetworkIssue.noInternet);

      service.dispose();
      async.flushMicrotasks();
    });
  });

  test(
    'active offline recovery polls with backoff and fires restored once',
    () {
      fakeAsync((async) {
        when(() => probe.runAll()).thenAnswer((_) async => _failSummary);

        final service = createService();
        async.flushMicrotasks();
        expect(service.currentState, NetworkState.disconnected);

        var restoredCount = 0;
        service.connectivityRestoredStream.listen((_) => restoredCount++);

        when(() => probe.runAll()).thenAnswer((_) async => _okSummary);

        // No connectivity event: the offline backoff timer alone must recover.
        async
          ..elapse(const Duration(seconds: 2))
          ..flushMicrotasks();

        expect(service.currentState, NetworkState.connected);
        expect(restoredCount, 1);

        async
          ..elapse(const Duration(seconds: 20))
          ..flushMicrotasks();
        expect(service.currentState, NetworkState.connected);
        expect(restoredCount, 1);

        service.dispose();
        async.flushMicrotasks();
      });
    },
  );

  test('slow HTTP hits mark unstable and a fast response recovers', () {
    fakeAsync((async) {
      final service = createService(pingChecker: () async => 100);
      async.flushMicrotasks();
      expect(service.currentState, NetworkState.connected);

      service
        ..reportLatency(3000)
        ..reportLatency(3000);
      expect(service.currentState, NetworkState.connected);

      service.reportLatency(3000);
      expect(service.currentState, NetworkState.unstable);

      service.reportLatency(50);
      expect(service.currentState, NetworkState.connected);

      service.dispose();
      async.flushMicrotasks();
    });
  });

  test('slow ping hits mark unstable and the 30s decay recovers', () {
    fakeAsync((async) {
      var latency = 100;
      final service = createService(pingChecker: () async => latency);
      async.flushMicrotasks();
      expect(service.currentState, NetworkState.connected);

      latency = 900;
      for (var i = 0; i < NetworkConfig.maxSlowHits; i++) {
        unawaited(service.checkNow());
        async.flushMicrotasks();
      }
      expect(service.currentState, NetworkState.unstable);

      latency = 100;
      async
        ..elapse(const Duration(seconds: 31))
        ..flushMicrotasks();
      expect(service.currentState, NetworkState.connected);

      service.dispose();
      async.flushMicrotasks();
    });
  });

  test('hasConnection awaits the in-flight initial check', () {
    fakeAsync((async) {
      final completer = Completer<int?>();
      final service = createService(pingChecker: () => completer.future);

      bool? connected;
      unawaited(
        service.hasConnection().then((value) {
          connected = value;
        }),
      );
      async.flushMicrotasks();
      expect(service.currentState, NetworkState.checking);
      expect(connected, isNull);

      completer.complete(120);
      async.flushMicrotasks();

      expect(connected, isTrue);
      expect(service.currentState, NetworkState.connected);

      service.dispose();
      async.flushMicrotasks();
    });
  });

  test('epoch guard discards a stale in-flight result', () {
    fakeAsync((async) {
      final pings = <Completer<int?>>[];
      Future<int?> ping() {
        final completer = Completer<int?>();
        pings.add(completer);
        return completer.future;
      }

      final service = createService(pingChecker: ping);
      async.flushMicrotasks();
      expect(pings, hasLength(1));

      // An OS connectivity change invalidates the in-flight check.
      events.add([ConnectivityResult.mobile]);
      async.flushMicrotasks();
      expect(pings, hasLength(1));

      pings.first.complete(null);
      async.flushMicrotasks();
      expect(pings, hasLength(2));

      pings[1].complete(120);
      async.flushMicrotasks();

      expect(service.currentState, NetworkState.connected);
      expect(service.lastIssue, NetworkIssue.none);

      service.dispose();
      async.flushMicrotasks();
    });
  });

  test('reportRequestFailure triggers a consensus check debounced 3s', () {
    fakeAsync((async) {
      var pings = 0;
      final service = createService(
        pingChecker: () async {
          pings++;
          return 100;
        },
      );
      async.flushMicrotasks();
      expect(pings, 1);

      service.reportRequestFailure();
      async.flushMicrotasks();
      expect(pings, 2);

      service.reportRequestFailure();
      async.flushMicrotasks();
      expect(pings, 2);

      async.elapse(NetworkConfig.failureCheckDebounce);
      service.reportRequestFailure();
      async.flushMicrotasks();
      expect(pings, 3);

      service.dispose();
      async.flushMicrotasks();
    });
  });

  test('lifecycle: paused stops timers, resumed checks, inactive does not', () {
    fakeAsync((async) {
      var pings = 0;
      final service = createService(
        pingChecker: () async {
          pings++;
          return 100;
        },
      );
      async.flushMicrotasks();
      expect(pings, 1);

      service.didChangeAppLifecycleState(AppLifecycleState.paused);
      async
        ..elapse(const Duration(seconds: 20))
        ..flushMicrotasks();
      expect(pings, 1);

      service.didChangeAppLifecycleState(AppLifecycleState.inactive);
      async
        ..elapse(const Duration(seconds: 6))
        ..flushMicrotasks();
      expect(pings, 1);

      service.didChangeAppLifecycleState(AppLifecycleState.resumed);
      async.flushMicrotasks();
      expect(pings, 2);

      async
        ..elapse(const Duration(seconds: NetworkConfig.pingIntervalSeconds))
        ..flushMicrotasks();
      expect(pings, 3);

      service.didChangeAppLifecycleState(AppLifecycleState.inactive);
      async
        ..elapse(const Duration(seconds: NetworkConfig.pingIntervalSeconds))
        ..flushMicrotasks();
      expect(pings, 4);

      service.dispose();
      async.flushMicrotasks();
    });
  });

  test(
    're-emits disconnected when the issue changes without a state change',
    () {
      fakeAsync((async) {
        when(() => connectivity.checkConnectivity())
            .thenAnswer((_) async => []);

        final service = createService();
        async.flushMicrotasks();
        expect(service.lastIssue, NetworkIssue.noInterface);

        final states = <NetworkState>[];
        service.stateStream.listen(states.add);

        when(() => connectivity.checkConnectivity())
            .thenAnswer((_) async => [ConnectivityResult.wifi]);
        when(() => probe.runAll()).thenAnswer((_) async => _portalSummary);

        events.add([ConnectivityResult.wifi]);
        async.flushMicrotasks();

        expect(service.currentState, NetworkState.disconnected);
        expect(service.lastIssue, NetworkIssue.captivePortal);
        expect(states, [NetworkState.disconnected]);

        service.dispose();
        async.flushMicrotasks();
      });
    },
  );

  test('idle pingIntervalSeconds is 30 and mixed [wifi, none] counts as online interface', () {
    expect(NetworkConfig.pingIntervalSeconds, 30);

    fakeAsync((async) {
      when(() => connectivity.checkConnectivity()).thenAnswer(
        (_) async => [ConnectivityResult.wifi, ConnectivityResult.none],
      );

      final service = createService();
      async.flushMicrotasks();

      expect(service.currentState, NetworkState.connected);
      expect(service.lastIssue, NetworkIssue.none);

      service.dispose();
      async.flushMicrotasks();
    });
  });
}
