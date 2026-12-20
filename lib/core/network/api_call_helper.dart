import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:fpdart/fpdart.dart';
import 'package:m_kemet/core/error/exceptions.dart';
import 'package:m_kemet/core/error/failure.dart';

/// Maps a [DioException] to a [ServerFailure], preserving typed [ServerException]
/// and [NetworkException] instances attached by [ErrorInterceptor].
ServerFailure mapDioExceptionToFailure(
  DioException e, {
  String fallbackMessage = 'Server error',
}) {
  if (e.error is ServerException) {
    return ServerFailure(e.error! as ServerException);
  }

  final data = e.response?.data;
  final responseData = data is Map<String, dynamic> ? data : null;
  final responseMessage = responseData?['message']?.toString();
  final message = (responseMessage != null && responseMessage.isNotEmpty)
      ? responseMessage
      : (e.message ?? fallbackMessage);

  final retryAfterHeader = e.response?.headers.value('retry-after');
  final retryAfterSeconds = int.tryParse(retryAfterHeader?.trim() ?? '');

  return ServerFailure(
    ServerException(
      e.response?.statusCode ?? 500,
      message,
      null,
      responseData: responseData,
      retryAfterSeconds: retryAfterSeconds,
    ),
  );
}

/// Runs a remote repository call and maps [ServerException], [DioException],
/// and unexpected errors into [Left(ServerFailure)].
Future<Either<Failure, T>> safeApiCall<T>(
  Future<T> Function() call, {
  String fallbackMessage = 'Server error',
}) async {
  try {
    return Right(await call());
  } on ServerException catch (e) {
    return Left(ServerFailure(e));
  } on DioException catch (e) {
    if (e.type == DioExceptionType.cancel) {
      return const Left(ServerFailure(CancelledException()));
    }
    return Left(mapDioExceptionToFailure(e, fallbackMessage: fallbackMessage));
  } on Object catch (e) {
    if (kDebugMode) {
      debugPrint('safeApiCall unexpected error: $e');
    }
    return Left(ServerFailure(ServerException(500, fallbackMessage, null)));
  }
}
