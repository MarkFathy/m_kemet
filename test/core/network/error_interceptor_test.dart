import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:m_kemet/core/error/exceptions.dart';
import 'package:m_kemet/core/network/interceptors/error_interceptor.dart';

class _CapturingErrorHandler extends ErrorInterceptorHandler {
  DioException? rejectedError;
  DioException? forwardedError;

  @override
  void reject(DioException err, [bool callFollowingErrorInterceptor = false]) {
    rejectedError = err;
  }

  @override
  void next(DioException err) {
    forwardedError = err;
  }
}

void main() {
  late ErrorInterceptor interceptor;
  late RequestOptions requestOptions;

  setUp(() {
    interceptor = ErrorInterceptor();
    requestOptions = RequestOptions(path: '/api/test');
  });

  group('ErrorInterceptor', () {
    test('forwards cancel errors via handler.next without wrapping', () {
      final handler = _CapturingErrorHandler();
      final err = DioException(
        requestOptions: requestOptions,
        type: DioExceptionType.cancel,
      );

      interceptor.onError(err, handler);

      expect(handler.forwardedError, same(err));
      expect(handler.rejectedError, isNull);
    });

    test('maps connectionTimeout, receiveTimeout, sendTimeout to NetworkException', () {
      for (final entry in {
        DioExceptionType.connectionTimeout: NetworkErrorKind.connectionTimeout,
        DioExceptionType.receiveTimeout: NetworkErrorKind.receiveTimeout,
        DioExceptionType.sendTimeout: NetworkErrorKind.sendTimeout,
      }.entries) {
        final handler = _CapturingErrorHandler();
        final err = DioException(
          requestOptions: requestOptions,
          type: entry.key,
        );

        interceptor.onError(err, handler);

        final mapped = handler.rejectedError?.error;
        expect(mapped, isA<NetworkException>());
        expect((mapped! as NetworkException).kind, entry.value);
      }
    });

    test('maps connectionError with SocketException host lookup to hostUnreachable', () {
      final handler = _CapturingErrorHandler();
      final err = DioException(
        requestOptions: requestOptions,
        type: DioExceptionType.connectionError,
        error: const SocketException('Failed host lookup: example.com'),
      );

      interceptor.onError(err, handler);

      final mapped = handler.rejectedError!.error! as NetworkException;
      expect(mapped.kind, NetworkErrorKind.hostUnreachable);
    });

    test('maps HTTP status codes 400, 401, 404, 409, and 500 to typed exceptions', () {
      final cases = <int, Type>{
        400: BadRequestException,
        401: UnauthorizedException,
        404: NotFoundException,
        409: ConflictException,
        500: FetchDataException,
      };

      for (final entry in cases.entries) {
        final handler = _CapturingErrorHandler();
        final err = DioException(
          requestOptions: requestOptions,
          type: DioExceptionType.badResponse,
          response: Response<dynamic>(
            requestOptions: requestOptions,
            statusCode: entry.key,
            data: {'message': 'err ${entry.key}'},
          ),
        );

        interceptor.onError(err, handler);

        final mapped = handler.rejectedError?.error;
        expect(mapped.runtimeType, entry.value);
        final serverEx = mapped! as ServerException;
        expect(serverEx.statusCode, entry.key);
        expect(serverEx.message, 'err ${entry.key}');
      }
    });

    test('extracts validation issues from Map or List and retryAfterSeconds', () {
      final handler = _CapturingErrorHandler();
      final err = DioException(
        requestOptions: requestOptions,
        type: DioExceptionType.badResponse,
        response: Response<dynamic>(
          requestOptions: requestOptions,
          statusCode: 400,
          headers: Headers.fromMap({
            'retry-after': ['45'],
          }),
          data: {
            'message': 'Validation failed',
            'errors': {
              'email': ['Invalid email'],
              'password': ['Too short'],
            },
          },
        ),
      );

      interceptor.onError(err, handler);

      final mapped = handler.rejectedError!.error! as BadRequestException;
      expect(mapped.validationIssues, ['Invalid email', 'Too short']);
      expect(mapped.retryAfterSeconds, 45);
      expect(mapped.responseData?['message'], 'Validation failed');
    });

    test('extracts retryAfterSeconds from nested data map when header absent', () {
      final handler = _CapturingErrorHandler();
      final err = DioException(
        requestOptions: requestOptions,
        type: DioExceptionType.badResponse,
        response: Response<dynamic>(
          requestOptions: requestOptions,
          statusCode: 429,
          data: {
            'message': 'Too many requests',
            'data': {'remaining_seconds': '90'},
          },
        ),
      );

      interceptor.onError(err, handler);

      final mapped = handler.rejectedError!.error! as FetchDataException;
      expect(mapped.retryAfterSeconds, 90);
    });

    test('falls back to error/title when message is not a String', () {
      final handler = _CapturingErrorHandler();
      final err = DioException(
        requestOptions: requestOptions,
        type: DioExceptionType.badResponse,
        message: 'Dio default',
        response: Response<dynamic>(
          requestOptions: requestOptions,
          statusCode: 400,
          data: {
            'message': ['not', 'a', 'string'],
            'error': 'Fallback error',
          },
        ),
      );

      interceptor.onError(err, handler);

      final mapped = handler.rejectedError!.error! as BadRequestException;
      expect(mapped.message, 'Fallback error');
    });

    test('emits empty message on NetworkException instead of hardcoded Arabic', () {
      for (final type in const [
        DioExceptionType.connectionError,
        DioExceptionType.connectionTimeout,
        DioExceptionType.receiveTimeout,
        DioExceptionType.sendTimeout,
      ]) {
        final handler = _CapturingErrorHandler();
        final err = DioException(
          requestOptions: requestOptions,
          type: type,
        );

        interceptor.onError(err, handler);

        final mapped = handler.rejectedError!.error! as NetworkException;
        expect(mapped.message, isEmpty);
      }
    });
  });
}
