import 'package:dio/dio.dart';
import 'package:fpdart/fpdart.dart';
import 'package:m_kemet/src/core/error/failure.dart';
import 'package:m_kemet/src/core/network/api_call_helper.dart';
import 'package:m_kemet/src/features/auth/domain/entities/country_entity.dart';
import 'package:m_kemet/src/features/candidate_search/data/datasources/candidate_search_remote_data_source.dart';
import 'package:m_kemet/src/features/candidate_search/domain/entities/candidate_search_filter_entity.dart';
import 'package:m_kemet/src/features/candidate_search/domain/entities/paginated_candidates_entity.dart';
import 'package:m_kemet/src/features/candidate_search/domain/repositories/candidate_search_repository.dart';
import 'package:m_kemet/src/features/job_seeker/domain/entities/profession_entity.dart';

class CandidateSearchRepositoryImpl implements CandidateSearchRepository {
  final CandidateSearchRemoteDataSource remoteDataSource;

  CandidateSearchRepositoryImpl({required this.remoteDataSource});

  PaginatedCandidatesEntity _toEntity(
    PaginatedCandidatesModelResult modelResult,
  ) => PaginatedCandidatesEntity(
    candidates: modelResult.candidates,
    currentPage: modelResult.currentPage,
    lastPage: modelResult.lastPage,
    total: modelResult.total,
    hasMore: modelResult.hasMore,
  );

  @override
  Future<Either<Failure, PaginatedCandidatesEntity>> getInitialCandidates({
    int page = 1,
    CancelToken? cancelToken,
  }) => safeApiCall(
    () async => _toEntity(
      await remoteDataSource.getInitialCandidates(
        page: page,
        cancelToken: cancelToken,
      ),
    ),
    fallbackMessage: 'فشل في تحميل المرشحين',
  );

  @override
  Future<Either<Failure, PaginatedCandidatesEntity>> searchCandidates(
    String query, {
    int page = 1,
    CancelToken? cancelToken,
  }) => safeApiCall(
    () async => _toEntity(
      await remoteDataSource.searchCandidates(
        query,
        page: page,
        cancelToken: cancelToken,
      ),
    ),
    fallbackMessage: 'فشل في البحث عن المرشحين',
  );

  @override
  Future<Either<Failure, PaginatedCandidatesEntity>> filterCandidates(
    CandidateSearchFilterEntity filter, {
    int page = 1,
    CancelToken? cancelToken,
  }) => safeApiCall(
    () async => _toEntity(
      await remoteDataSource.filterCandidates(
        filter,
        page: page,
        cancelToken: cancelToken,
      ),
    ),
    fallbackMessage: 'فشل في تصفية المرشحين',
  );

  @override
  Future<Either<Failure, List<CountryEntity>>> getTopCountries() => safeApiCall(
    remoteDataSource.getTopCountries,
    fallbackMessage: 'فشل في تحميل قائمة الدول',
  );

  @override
  Future<Either<Failure, List<ProfessionEntity>>> getPopularProfessions() =>
      safeApiCall(
        remoteDataSource.getPopularProfessions,
        fallbackMessage: 'فشل في تحميل المهن الشائعة',
      );
}
