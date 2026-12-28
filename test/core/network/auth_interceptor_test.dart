import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:m_kemet/core/network/api_endpoints.dart';
import 'package:m_kemet/core/network/interceptors/auth_interceptor.dart';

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
  Response<dynamic>? resolvedResponse;
  final Completer<void> done = Completer<void>();

  @override
  void next(DioException err) {
    nextCalled = true;
    if (!done.isCompleted) done.complete();
  }

  @override
  void resolve(Response<dynamic> response) {
    resolvedResponse = response;
    if (!done.isCompleted) done.complete();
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

  test(
    'onError refreshes token once and retries original request with new Bearer token',
    () async {
      var accessToken = 'old-token';
      var refreshToken = 'refresh-1';
      var forceLogoutCalls = 0;

      final bareAdapter = _RecordingAdapter((options) async {
        if (options.path == ApiEndpoints.refreshToken) {
          return ResponseBody.fromString(
            jsonEncode({
              'access_token': 'new-token',
              'refresh_token': 'refresh-2',
            }),
            200,
            headers: {
              Headers.contentTypeHeader: [Headers.jsonContentType],
            },
          );
        }
        return ResponseBody.fromString(
          jsonEncode({'ok': true}),
          200,
          headers: {
            Headers.contentTypeHeader: [Headers.jsonContentType],
          },
        );
      });
      final bareDio = Dio()..httpClientAdapter = bareAdapter;
      final interceptor = AuthInterceptor(
        bareDio,
        readAccessToken: () async => accessToken,
        readRefreshToken: () async => refreshToken,
        writeAccessToken: (token) async => accessToken = token,
        writeRefreshToken: (token) async => refreshToken = token,
        onForceLogout: () async => forceLogoutCalls++,
      );

      final options = RequestOptions(
        path: ApiEndpoints.profile,
        headers: {'Authorization': 'Bearer old-token'},
      );
      final handler = _RecordingErrorHandler();
      final err = DioException(
        requestOptions: options,
        response: Response(requestOptions: options, statusCode: 401),
        type: DioExceptionType.badResponse,
      );

      interceptor.onError(err, handler);
      await handler.done.future;

      expect(forceLogoutCalls, 0);
      expect(accessToken, 'new-token');
      expect(refreshToken, 'refresh-2');
      expect(bareAdapter.requests.length, 2);
      expect(bareAdapter.requests[0].path, ApiEndpoints.refreshToken);
      expect(bareAdapter.requests[1].path, ApiEndpoints.profile);
      expect(
        bareAdapter.requests[1].headers['Authorization'],
        'Bearer new-token',
      );
      expect(handler.resolvedResponse?.statusCode, 200);
    },
  );

  test(
    'two concurrent 401s share a single refresh-token call when queued',
    () async {
      var accessToken = 'expired-token';
      var refreshCalls = 0;

      final bareAdapter = _RecordingAdapter((options) async {
        if (options.path == ApiEndpoints.refreshToken) {
          refreshCalls++;
          await Future<void>.delayed(const Duration(milliseconds: 10));
          return ResponseBody.fromString(
            jsonEncode({'access_token': 'fresh-token'}),
            200,
            headers: {
              Headers.contentTypeHeader: [Headers.jsonContentType],
            },
          );
        }
        return ResponseBody.fromString(
          jsonEncode({'ok': true}),
          200,
          headers: {
            Headers.contentTypeHeader: [Headers.jsonContentType],
          },
        );
      });
      final bareDio = Dio()..httpClientAdapter = bareAdapter;

      final mainAdapter = _RecordingAdapter(
        (_) async => ResponseBody.fromString(
          jsonEncode({'message': 'Unauthorized'}),
          401,
          headers: {
            Headers.contentTypeHeader: [Headers.jsonContentType],
          },
        ),
      );
      final dio = Dio()
        ..httpClientAdapter = mainAdapter
        ..interceptors.add(
          AuthInterceptor(
            bareDio,
            readAccessToken: () async => accessToken,
            readRefreshToken: () async => 'refresh-token',
            writeAccessToken: (token) async => accessToken = token,
            writeRefreshToken: (_) async {},
            onForceLogout: () async {},
          ),
        );

      final responses = await Future.wait([
        dio.get<dynamic>(
          ApiEndpoints.profile,
          options: Options(headers: {'Authorization': 'Bearer expired-token'}),
        ),
        dio.get<dynamic>(
          ApiEndpoints.notifications,
          options: Options(headers: {'Authorization': 'Bearer expired-token'}),
        ),
      ]);

      expect(refreshCalls, 1);
      expect(responses.every((r) => r.statusCode == 200), isTrue);
    },
  );

  test(
    'onError clones FormData when retrying an upload after 401 refresh',
    () async {
      var accessToken = 'old-token';
      FormData? retriedFormData;

      final bareAdapter = _RecordingAdapter((options) async {
        if (options.path == ApiEndpoints.refreshToken) {
          return ResponseBody.fromString(
            jsonEncode({'access_token': 'new-token'}),
            200,
            headers: {
              Headers.contentTypeHeader: [Headers.jsonContentType],
            },
          );
        }
        retriedFormData = options.data as FormData?;
        return ResponseBody.fromString(
          jsonEncode({'uploaded': true}),
          200,
          headers: {
            Headers.contentTypeHeader: [Headers.jsonContentType],
          },
        );
      });
      final bareDio = Dio()..httpClientAdapter = bareAdapter;
      final interceptor = AuthInterceptor(
        bareDio,
        readAccessToken: () async => accessToken,
        readRefreshToken: () async => 'refresh-token',
        writeAccessToken: (token) async => accessToken = token,
        writeRefreshToken: (_) async {},
        onForceLogout: () async {},
      );

      final originalForm = FormData.fromMap({'document_type': 'passport'})
        // Mark original as finalized to simulate a sent multipart request.
        ..finalize();

      final options = RequestOptions(
        path: ApiEndpoints.candidateDocuments,
        method: 'POST',
        data: originalForm,
        headers: {'Authorization': 'Bearer old-token'},
      );
      final handler = _RecordingErrorHandler();
      final err = DioException(
        requestOptions: options,
        response: Response(requestOptions: options, statusCode: 401),
        type: DioExceptionType.badResponse,
      );

      interceptor.onError(err, handler);
      await handler.done.future;

      expect(handler.resolvedResponse?.statusCode, 200);
      expect(retriedFormData, isNotNull);
      expect(identical(retriedFormData, originalForm), isFalse);
      expect(
        retriedFormData!.fields.any(
          (e) => e.key == 'document_type' && e.value == 'passport',
        ),
        isTrue,
      );
    },
  );

  test(
    'refresh endpoint returning 401/403 triggers force-logout exactly once',
    () async {
      var forceLogoutCalls = 0;

      final bareAdapter = _RecordingAdapter(
        (_) async => ResponseBody.fromString(
          jsonEncode({'message': 'Expired'}),
          401,
          headers: {
            Headers.contentTypeHeader: [Headers.jsonContentType],
          },
        ),
      );
      final bareDio = Dio()..httpClientAdapter = bareAdapter;
      final interceptor = AuthInterceptor(
        bareDio,
        readAccessToken: () async => 'expired-token',
        readRefreshToken: () async => 'expired-refresh',
        writeAccessToken: (_) async {},
        writeRefreshToken: (_) async {},
        onForceLogout: () async => forceLogoutCalls++,
      );

      final handlers = <_RecordingErrorHandler>[];
      for (var i = 0; i < 2; i++) {
        final options = RequestOptions(
          path: ApiEndpoints.profile,
          headers: {'Authorization': 'Bearer expired-token'},
        );
        final handler = _RecordingErrorHandler();
        handlers.add(handler);
        final err = DioException(
          requestOptions: options,
          response: Response(requestOptions: options, statusCode: 401),
          type: DioExceptionType.badResponse,
        );
        interceptor.onError(err, handler);
      }

      await Future.wait(handlers.map((h) => h.done.future));

      expect(forceLogoutCalls, 1);
    },
  );

  test('network error during refresh does not trigger force-logout', () async {
    var forceLogoutCalls = 0;

    final bareAdapter = _RecordingAdapter((options) async {
      throw DioException(
        requestOptions: options,
        type: DioExceptionType.connectionError,
      );
    });
    final bareDio = Dio()..httpClientAdapter = bareAdapter;
    final interceptor = AuthInterceptor(
      bareDio,
      readAccessToken: () async => 'old-token',
      readRefreshToken: () async => 'refresh-token',
      writeAccessToken: (_) async {},
      writeRefreshToken: (_) async {},
      onForceLogout: () async => forceLogoutCalls++,
    );

    final options = RequestOptions(
      path: ApiEndpoints.profile,
      headers: {'Authorization': 'Bearer old-token'},
    );
    final handler = _RecordingErrorHandler();
    final err = DioException(
      requestOptions: options,
      response: Response(requestOptions: options, statusCode: 401),
      type: DioExceptionType.badResponse,
    );

    interceptor.onError(err, handler);
    await handler.done.future;

    expect(forceLogoutCalls, 0);
    expect(handler.nextCalled, isTrue);
  });
}
