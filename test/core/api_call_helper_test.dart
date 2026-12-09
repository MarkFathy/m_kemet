import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:m_kemet/src/core/error/exceptions.dart';
import 'package:m_kemet/src/core/network/api_call_helper.dart';

void main() {
  group('mapDioExceptionToFailure / safeApiCall', () {
    final requestOptions = RequestOptions(path: '/api/candidate/my-document');

    test(
      'preserves NotFoundException(404) attached by ErrorInterceptor',
      () async {
        final dioError = DioException(
          requestOptions: requestOptions,
          response: Response(requestOptions: requestOptions, statusCode: 404),
          error: const NotFoundException(404, 'Profile not found', null),
        );

        final result = await safeApiCall<String>(() => Future.error(dioError));

        expect(result.isLeft(), isTrue);
        result.fold((failure) {
          expect(failure.serverException, isA<NotFoundException>());
          expect(failure.serverException.statusCode, 404);
          expect(failure.serverException.message, 'Profile not found');
        }, (_) => fail('Expected Left'));
      },
    );

    test('preserves NetworkException attached by ErrorInterceptor', () async {
      final dioError = DioException(
        requestOptions: requestOptions,
        type: DioExceptionType.connectionError,
        error: const NetworkException(
          NetworkErrorKind.hostUnreachable,
          message: 'لا يوجد اتصال بالإنترنت',
        ),
      );

      final result = await safeApiCall<String>(() => Future.error(dioError));

      expect(result.isLeft(), isTrue);
      result.fold((failure) {
        expect(failure.serverException, isA<NetworkException>());
        expect(failure.serverException.message, 'لا يوجد اتصال بالإنترنت');
      }, (_) => fail('Expected Left'));
    });

    test(
      'maps cancellation to CancelledException instead of a generic error',
      () async {
        final dioError = DioException(
          requestOptions: requestOptions,
          type: DioExceptionType.cancel,
        );

        final result = await safeApiCall<String>(() => Future.error(dioError));

        expect(result.isLeft(), isTrue);
        result.fold((failure) {
          expect(failure.serverException, isA<CancelledException>());
          expect(failure.serverException.statusCode, 0);
          expect(failure.serverException.message, isEmpty);
        }, (_) => fail('Expected Left'));
      },
    );

    test('falls back to response message when DioException.error is not ServerException', () {
      final dioError = DioException(
        requestOptions: requestOptions,
        response: Response(
          requestOptions: requestOptions,
          statusCode: 422,
          data: {'message': 'Invalid phone number'},
        ),
      );

      final failure = mapDioExceptionToFailure(dioError);
      expect(failure.serverException.statusCode, 422);
      expect(failure.serverException.message, 'Invalid phone number');
    });
  });
}
