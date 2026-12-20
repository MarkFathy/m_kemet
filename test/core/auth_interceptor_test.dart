import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:m_kemet/src/core/network/api_endpoints.dart';
import 'package:m_kemet/src/core/network/interceptors/auth_interceptor.dart';

class _RecordingAdapter implements HttpClientAdapter {
  _RecordingAdapter(this._onFetch);

  final Future<ResponseBody> Function(RequestOptions options) _onFetch;
  final List<RequestOptions> requests = [];

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) {
    requests.add(options);
    return _onFetch(options);
  }

  @override
  void close({bool force = false}) {}
}

class _RecordingErrorHandler extends ErrorInterceptorHandler {
  bool nextCalled = false;

  @override
  void next(DioException err) {
    nextCalled = true;
  }
}

void main() {
  test('onError does not attempt token refresh on 401 from logout', () async {
    final bareAdapter = _RecordingAdapter(
      (_) async => ResponseBody.fromString('{}', 200),
    );
    final bareDio = Dio()..httpClientAdapter = bareAdapter;
    final interceptor = AuthInterceptor(bareDio);

    final handler = _RecordingErrorHandler();
    final err = DioException(
      requestOptions: RequestOptions(path: ApiEndpoints.logout),
      response: Response(
        requestOptions: RequestOptions(path: ApiEndpoints.logout),
        statusCode: 401,
      ),
      type: DioExceptionType.badResponse,
    );

    interceptor.onError(err, handler);
    await Future<void>.delayed(Duration.zero);

    expect(bareAdapter.requests, isEmpty);
    expect(handler.nextCalled, isTrue);
  });

  test(
    'onError does not retry a second time when _auth_retried is true',
    () async {
      final bareAdapter = _RecordingAdapter(
        (_) async => ResponseBody.fromString('{}', 200),
      );
      final bareDio = Dio()..httpClientAdapter = bareAdapter;
      final interceptor = AuthInterceptor(bareDio);

      final options = RequestOptions(
        path: ApiEndpoints.profile,
        extra: {'_auth_retried': true},
      );
      final handler = _RecordingErrorHandler();
      final err = DioException(
        requestOptions: options,
        response: Response(requestOptions: options, statusCode: 401),
        type: DioExceptionType.badResponse,
      );

      interceptor.onError(err, handler);
      await Future<void>.delayed(Duration.zero);

      expect(bareAdapter.requests, isEmpty);
      expect(handler.nextCalled, isTrue);
    },
  );
}
