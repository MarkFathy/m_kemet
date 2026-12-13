import 'package:dio/dio.dart';
import 'package:fpdart/fpdart.dart';
import 'package:m_kemet/src/core/error/exceptions.dart';
import 'package:m_kemet/src/core/error/failure.dart';
import 'package:m_kemet/src/core/network/api_call_helper.dart';
import 'package:m_kemet/src/features/bookmarks/data/datasources/bookmarks_local_data_source.dart';
import 'package:m_kemet/src/features/bookmarks/data/datasources/bookmarks_remote_data_source.dart';
import 'package:m_kemet/src/features/bookmarks/domain/repositories/bookmarks_repository.dart';
import 'package:m_kemet/src/features/company/domain/entities/candidate_entity.dart';

class BookmarksRepositoryImpl implements BookmarksRepository {
  final BookmarksRemoteDataSource remoteDataSource;
  final BookmarksLocalDataSource localDataSource;

  BookmarksRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
  });

  @override
  Future<Either<Failure, List<CandidateEntity>>> getBookmarks() async {
    try {
      final remoteResult = await remoteDataSource.getBookmarks();
      await localDataSource.saveBookmarks(remoteResult);
      return Right(remoteResult);
    } on ServerException catch (e) {
      return _fallbackOrFailure(ServerFailure(e));
    } on DioException catch (e) {
      return _fallbackOrFailure(
        mapDioExceptionToFailure(
          e,
          fallbackMessage: 'Failed to load bookmarks',
        ),
      );
    } on Object catch (e) {
      return Left(ServerFailure(ServerException(500, e.toString(), null)));
    }
  }

  Future<Either<Failure, List<CandidateEntity>>> _fallbackOrFailure(
    ServerFailure failure,
  ) async {
    try {
      final localResult = await localDataSource.getBookmarks();
      if (localResult.isNotEmpty) return Right(localResult);
    } on Object catch (_) {}
    return Left(failure);
  }

  @override
  Future<Either<Failure, CandidateEntity>> toggleBookmark(String candidateId) =>
      safeApiCall(() async {
        final result = await remoteDataSource.toggleBookmark(candidateId);
        await localDataSource.toggleBookmark(candidateId);
        return result;
      }, fallbackMessage: 'Failed to update bookmark');
}
