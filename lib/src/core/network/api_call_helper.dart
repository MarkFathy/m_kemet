import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:m_kemet/src/core/error/exceptions.dart';
import 'package:m_kemet/src/core/error/failure.dart';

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
  final responseMessage = data is Map<String, dynamic>
      ? data['message']?.toString()
      : null;
  final message = (responseMessage != null && responseMessage.isNotEmpty)
      ? responseMessage
      : (e.message ?? fallbackMessage);

  return ServerFailure(
    ServerException(e.response?.statusCode ?? 500, message, null),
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
    return Left(ServerFailure(ServerException(500, e.toString(), null)));
  }
}
