import 'package:dio/dio.dart';
import 'package:fpdart/fpdart.dart';
import 'package:m_kemet/core/error/exceptions.dart';
import 'package:m_kemet/core/network/request_cancellation.dart';
import 'package:m_kemet/features/bookmarks/data/datasources/bookmarks_local_data_source.dart';
import 'package:m_kemet/features/bookmarks/data/datasources/bookmarks_remote_data_source.dart';
import 'package:m_kemet/features/bookmarks/domain/entities/shared/bookmarks_failure.dart';
import 'package:m_kemet/features/bookmarks/domain/repositories/bookmarks_repository.dart';
import 'package:m_kemet/shared/domain/entities/candidate_entity.dart';

final class BookmarksRepositoryImpl implements BookmarksRepository {
  final BookmarksRemoteDataSource remoteDataSource;
  final BookmarksLocalDataSource localDataSource;

  BookmarksRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
  });

  @override
  Future<Either<BookmarksFailure, List<CandidateEntity>>> getBookmarks({
    RequestCancellation? cancellation,
  }) async {
    final (cancelToken, listener) = _attachCancelToken(cancellation);
    if (cancellation?.isCancelled ?? false) {
      return const Left(BookmarksFailure.cancelled());
    }
    try {
      final remoteResult = await remoteDataSource.getBookmarks(
        cancelToken: cancelToken,
      );
      await localDataSource.saveBookmarks(remoteResult);
      return Right(remoteResult);
    } on ServerException catch (e) {
      return _fallbackOrFailure(_mapServerException(e));
    } on DioException catch (e) {
      return _fallbackOrFailure(_mapDioException(e));
    } on FormatException {
      return const Left(BookmarksFailure.invalidResponse());
    } on Object {
      return const Left(BookmarksFailure.server());
    } finally {
      if (cancellation != null && listener != null) {
        cancellation.removeListener(listener);
      }
    }
  }

  Future<Either<BookmarksFailure, List<CandidateEntity>>> _fallbackOrFailure(
    BookmarksFailure failure,
  ) async {
    if (failure is CancelledBookmarksFailure) return Left(failure);
    try {
      final localResult = await localDataSource.getBookmarks();
      if (localResult.isNotEmpty) return Right(localResult);
    } on Object catch (_) {}
    return Left(failure);
  }

  @override
  Future<Either<BookmarksFailure, CandidateEntity>> toggleBookmark(
    String candidateId, {
    RequestCancellation? cancellation,
  }) async {
    final (cancelToken, listener) = _attachCancelToken(cancellation);
    if (cancellation?.isCancelled ?? false) {
      return const Left(BookmarksFailure.cancelled());
    }
    try {
      final result = await remoteDataSource.toggleBookmark(
        candidateId,
        cancelToken: cancelToken,
      );
      await localDataSource.upsertOrRemoveBookmark(result);
      return Right(result);
    } on ServerException catch (e) {
      return Left(_mapServerException(e));
    } on DioException catch (e) {
      return Left(_mapDioException(e));
    } on FormatException {
      return const Left(BookmarksFailure.invalidResponse());
    } on Object {
      return const Left(BookmarksFailure.server());
    } finally {
      if (cancellation != null && listener != null) {
        cancellation.removeListener(listener);
      }
    }
  }

  (CancelToken?, void Function()?) _attachCancelToken(
    RequestCancellation? cancellation,
  ) {
    if (cancellation == null || cancellation.isCancelled) return (null, null);
    final cancelToken = CancelToken();
    void listener() {
      if (!cancelToken.isCancelled) cancelToken.cancel();
    }
    cancellation.addListener(listener);
    return (cancelToken, listener);
  }

  BookmarksFailure _mapDioException(DioException e) {
    final error = e.error;
    if (error is ServerException) return _mapServerException(error);
    return switch (e.type) {
      DioExceptionType.cancel => const BookmarksFailure.cancelled(),
      DioExceptionType.connectionTimeout ||
      DioExceptionType.receiveTimeout ||
      DioExceptionType.sendTimeout ||
      DioExceptionType.connectionError => const BookmarksFailure.network(),
      DioExceptionType.badResponse => switch (e.response?.statusCode) {
        404 => const BookmarksFailure.notFound(),
        _ => BookmarksFailure.server(statusCode: e.response?.statusCode),
      },
      _ => const BookmarksFailure.server(),
    };
  }

  BookmarksFailure _mapServerException(ServerException e) {
    if (e is CancelledException) return const BookmarksFailure.cancelled();
    if (e is NetworkException) return const BookmarksFailure.network();
    if (e is NotFoundException || e.statusCode == 404) {
      return const BookmarksFailure.notFound();
    }
    final msg = e.message.trim();
    return BookmarksFailure.server(
      statusCode: e.statusCode,
      backendMessage: msg.isEmpty ? null : msg,
    );
  }
}
