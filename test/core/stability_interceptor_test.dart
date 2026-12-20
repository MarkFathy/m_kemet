import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:m_kemet/src/core/network/interceptors/stability_interceptor.dart';
import 'package:m_kemet/src/core/services/internet_connection_service.dart';

class _FakeService implements IInternetConnectionService {
  final List<int> latencies = [];
  int failureReports = 0;

  @override
  NetworkState currentState = NetworkState.connected;

  @override
  NetworkIssue lastIssue = NetworkIssue.none;

  @override
  Stream<NetworkState> get stateStream => const Stream.empty();

  @override
  Stream<void> get connectivityRestoredStream => const Stream.empty();

  @override
  bool get isStable => currentState == NetworkState.connected;

  @override
  Future<bool> hasConnection() async => true;

  @override
  Future<void> checkNow() async {}

  @override
  void reportLatency(int ms) => latencies.add(ms);

  @override
  void reportRequestFailure() => failureReports++;

  @override
  void dispose() {}
}

class _RecordingRequestHandler extends RequestInterceptorHandler {
  RequestOptions? nextOptions;

  @override
  void next(RequestOptions requestOptions) {
    nextOptions = requestOptions;
  }
}

class _RecordingResponseHandler extends ResponseInterceptorHandler {
  Response<dynamic>? nextResponse;

  @override
  void next(Response<dynamic> response) {
    nextResponse = response;
  }
}

class _RecordingErrorHandler extends ErrorInterceptorHandler {
  DioException? nextError;

  @override
  void next(DioException err) {
    nextError = err;
  }
}

void main() {
  late _FakeService service;
  late StabilityInterceptor interceptor;

  setUp(() {
    service = _FakeService();
    interceptor = StabilityInterceptor(service);
  });

  void rewindStart(RequestOptions options) {
    final key = options.extra.keys.firstWhere(
      (key) => options.extra[key] is int,
    );
    options.extra[key] = DateTime.now().millisecondsSinceEpoch - 50;
  }

  test('onRequest records a start time and continues the chain', () {
    final options = RequestOptions(path: '/test');
    final handler = _RecordingRequestHandler();

    interceptor.onRequest(options, handler);

    expect(handler.nextOptions, same(options));
    expect(options.extra.values.whereType<int>(), isNotEmpty);
  });

  test('onRequest skips timing when skipStability is set', () {
    final options = RequestOptions(
      path: '/test',
      extra: {StabilityInterceptor.skipKey: true},
    );
    final handler = _RecordingRequestHandler();

    interceptor.onRequest(options, handler);

    expect(options.extra.values.whereType<int>(), isEmpty);
  });

  test('onResponse reports the measured latency', () {
    final options = RequestOptions(path: '/test');
    interceptor.onRequest(options, _RecordingRequestHandler());
    rewindStart(options);

    interceptor.onResponse(
      Response<dynamic>(requestOptions: options, statusCode: 200),
      _RecordingResponseHandler(),
    );

    expect(service.latencies, hasLength(1));
    expect(service.latencies.single, greaterThanOrEqualTo(40));
    expect(service.failureReports, 0);
  });

  test('onResponse skips reporting when skipStability is set', () {
    final options = RequestOptions(
      path: '/test',
      extra: {StabilityInterceptor.skipKey: true},
    );

    interceptor.onResponse(
      Response<dynamic>(requestOptions: options, statusCode: 200),
      _RecordingResponseHandler(),
    );

    expect(service.latencies, isEmpty);
  });

  test('timeouts report latency and a request failure', () {
    final options = RequestOptions(path: '/test');
    interceptor.onRequest(options, _RecordingRequestHandler());
    rewindStart(options);

    final error = DioException(
      requestOptions: options,
      type: DioExceptionType.receiveTimeout,
    );
    final handler = _RecordingErrorHandler();

    interceptor.onError(error, handler);

    expect(service.latencies.single, greaterThanOrEqualTo(40));
    expect(service.failureReports, 1);
    expect(handler.nextError, same(error));
  });

  test('connectionError reports a failure only', () {
    final options = RequestOptions(path: '/test');
    interceptor.onRequest(options, _RecordingRequestHandler());

    final error = DioException(
      requestOptions: options,
      type: DioExceptionType.connectionError,
    );
    final handler = _RecordingErrorHandler();

    interceptor.onError(error, handler);

    expect(service.latencies, isEmpty);
    expect(service.failureReports, 1);
    expect(handler.nextError, same(error));
  });

  test('badResponse reports latency only', () {
    final options = RequestOptions(path: '/test');
    interceptor.onRequest(options, _RecordingRequestHandler());
    rewindStart(options);

    final error = DioException(
      requestOptions: options,
      type: DioExceptionType.badResponse,
      response: Response<dynamic>(requestOptions: options, statusCode: 500),
    );
    final handler = _RecordingErrorHandler();

    interceptor.onError(error, handler);

    expect(service.latencies, hasLength(1));
    expect(service.failureReports, 0);
    expect(handler.nextError, same(error));
  });

  test('cancel, badCertificate and unknown report nothing', () {
    for (final type in [
      DioExceptionType.cancel,
      DioExceptionType.badCertificate,
      DioExceptionType.unknown,
    ]) {
      final options = RequestOptions(path: '/test');
      interceptor.onRequest(options, _RecordingRequestHandler());
      final handler = _RecordingErrorHandler();

      interceptor.onError(
        DioException(requestOptions: options, type: type),
        handler,
      );

      expect(handler.nextError, isNotNull, reason: '$type must continue');
    }

    expect(service.latencies, isEmpty);
    expect(service.failureReports, 0);
  });
}
