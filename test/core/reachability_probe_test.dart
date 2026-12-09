import 'dart:async';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:m_kemet/src/core/services/internet_connection_service.dart';

void main() {
  late HttpServer server;
  late HttpClient client;
  late StreamSubscription<HttpRequest> serverSubscription;

  Uri uri(String path) =>
      Uri.parse('http://${server.address.address}:${server.port}$path');

  ProbeTarget target(String path, bool Function(int, String) isValid) =>
      ProbeTarget(uri(path), isValid);

  ProbeTarget ok204Target(String path) =>
      target(path, (statusCode, body) => statusCode == 204);

  ReachabilityProbe probeWith(List<ProbeTarget> targets) => ReachabilityProbe(
    targets: targets,
    httpClient: client,
    timeout: const Duration(seconds: 3),
  );

  setUp(() async {
    client = HttpClient();
    server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
    serverSubscription = server.listen((request) async {
      final response = request.response;
      switch (request.uri.path) {
        case '/204':
          response.statusCode = 204;
        case '/success':
          response
            ..statusCode = 200
            ..write('Success');
        case '/junk':
          response
            ..statusCode = 200
            ..write('<html>captive portal</html>');
        case '/redirect':
          response
            ..statusCode = 302
            ..headers.set(HttpHeaders.locationHeader, '/success');
        case '/500':
          response.statusCode = 500;
        default:
          response.statusCode = 404;
      }
      await response.close();
    });
  });

  tearDown(() async {
    await serverSubscription.cancel();
    client.close(force: true);
    await server.close(force: true);
  });

  test('204 response is ok with a latency measurement', () async {
    final probe = probeWith([ok204Target('/204')]);
    addTearDown(probe.close);

    final result = await probe.run(probe.targets.first);

    expect(result.isOk, isTrue);
    expect(result.latencyMs, isNotNull);
    expect(result.latencyMs, greaterThanOrEqualTo(0));
  });

  test('302 redirect is classified as captive portal', () async {
    final probe = probeWith([ok204Target('/redirect')]);
    addTearDown(probe.close);

    final result = await probe.run(probe.targets.first);

    expect(result.isPortal, isTrue);
  });

  test('200 with an unexpected body is classified as captive portal', () async {
    final probe = probeWith([ok204Target('/junk')]);
    addTearDown(probe.close);

    final result = await probe.run(probe.targets.first);

    expect(result.isPortal, isTrue);
  });

  test('200 containing Success satisfies the Apple captive target', () async {
    final probe = probeWith([
      target(
        '/success',
        (statusCode, body) => statusCode == 200 && body.contains('Success'),
      ),
    ]);
    addTearDown(probe.close);

    final result = await probe.run(probe.targets.first);

    expect(result.isOk, isTrue);
  });

  test('500 response is a failure', () async {
    final probe = probeWith([ok204Target('/500')]);
    addTearDown(probe.close);

    final result = await probe.run(probe.targets.first);

    expect(result.isFailed, isTrue);
  });

  test('connection refused is a failure', () async {
    final deadServer = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
    final deadPort = deadServer.port;
    await deadServer.close(force: true);

    final probe = ReachabilityProbe(
      targets: [
        ProbeTarget(
          Uri.parse('http://127.0.0.1:$deadPort/generate_204'),
          (statusCode, body) => statusCode == 204,
        ),
      ],
      httpClient: client,
      timeout: const Duration(seconds: 2),
    );
    addTearDown(probe.close);

    final result = await probe.run(probe.targets.first);

    expect(result.isFailed, isTrue);
  });

  test('runAll succeeds with 2 of 3 targets and picks an ok primary', () async {
    final probe = probeWith([
      ok204Target('/junk'),
      ok204Target('/204'),
      target(
        '/success',
        (statusCode, body) => statusCode == 200 && body.contains('Success'),
      ),
    ]);
    addTearDown(probe.close);

    final summary = await probe.runAll();

    expect(summary.isSuccess, isTrue);
    expect(summary.issue, NetworkIssue.none);
    expect(summary.latencyMs, isNotNull);
    expect(probe.primaryIndex, anyOf(1, 2));
  });

  test('runAll fails with captivePortal when any target is a portal', () async {
    final probe = probeWith([
      ok204Target('/500'),
      ok204Target('/junk'),
      ok204Target('/500'),
    ]);
    addTearDown(probe.close);

    final summary = await probe.runAll();

    expect(summary.isSuccess, isFalse);
    expect(summary.issue, NetworkIssue.captivePortal);
  });

  test(
    'runAll fails with noInternet when every target is unreachable',
    () async {
      final probe = probeWith([
        ok204Target('/500'),
        ok204Target('/404'),
        ok204Target('/500'),
      ]);
      addTearDown(probe.close);

      final summary = await probe.runAll();

      expect(summary.isSuccess, isFalse);
      expect(summary.issue, NetworkIssue.noInternet);
    },
  );

  test('runAll requires the configured consensus of successes', () async {
    final probe = probeWith([ok204Target('/204'), ok204Target('/500')]);
    addTearDown(probe.close);

    final summary = await probe.runAll();

    expect(summary.isSuccess, isFalse);
  });
}
