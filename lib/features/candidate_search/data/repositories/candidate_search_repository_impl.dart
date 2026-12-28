import 'package:dio/dio.dart';
import 'package:fpdart/fpdart.dart';
import 'package:m_kemet/core/error/exceptions.dart';
import 'package:m_kemet/core/network/api_call_helper.dart';
import 'package:m_kemet/core/network/request_cancellation.dart';
import 'package:m_kemet/features/candidate_search/data/datasources/candidate_search_remote_data_source.dart';
import 'package:m_kemet/features/candidate_search/data/models/search/candidate_search_filter_model.dart';
import 'package:m_kemet/features/candidate_search/domain/entities/lookups/candidate_search_lookups_entity.dart';
import 'package:m_kemet/features/candidate_search/domain/entities/search/candidate_search_filter_entity.dart';
import 'package:m_kemet/features/candidate_search/domain/entities/search/paginated_candidates_entity.dart';
import 'package:m_kemet/features/candidate_search/domain/entities/shared/candidate_search_failure.dart';
import 'package:m_kemet/features/candidate_search/domain/repositories/candidate_search_repository.dart';
import 'package:m_kemet/shared/domain/entities/country_entity.dart';
import 'package:m_kemet/shared/domain/entities/profession_entity.dart';

final class CandidateSearchRepositoryImpl implements CandidateSearchRepository {
  final CandidateSearchRemoteDataSource remoteDataSource;
  final String Function() currentLanguage;

  CandidateSearchLookupsEntity? _cachedLookups;
  String? _cachedLanguage;
  int _lookupCacheGeneration = 0;

  CandidateSearchRepositoryImpl({
    required this.remoteDataSource,
    String Function()? currentLanguage,
  }) : currentLanguage = currentLanguage ?? _defaultLanguage;

  static String _defaultLanguage() => 'ar';

  @override
  Future<Either<CandidateSearchFailure, PaginatedCandidatesEntity>>
  getInitialCandidates({int page = 1, RequestCancellation? cancellation}) =>
      _withCancelToken(
        cancellation,
        (token) => _runCall(
          () async => (await remoteDataSource.getInitialCandidates(
            page: page,
            cancelToken: token,
          )).toEntity(),
        ),
      );

  @override
  Future<Either<CandidateSearchFailure, PaginatedCandidatesEntity>>
  searchCandidates(
    String query, {
    int page = 1,
    RequestCancellation? cancellation,
  }) => _withCancelToken(
    cancellation,
    (token) => _runCall(
      () async => (await remoteDataSource.searchCandidates(
        query,
        page: page,
        cancelToken: token,
      )).toEntity(),
    ),
  );

  @override
  Future<Either<CandidateSearchFailure, PaginatedCandidatesEntity>>
  filterCandidates(
    CandidateSearchFilterEntity filter, {
    int page = 1,
    RequestCancellation? cancellation,
  }) => _withCancelToken(
    cancellation,
    (token) => _runCall(
      () async => (await remoteDataSource.filterCandidates(
        CandidateSearchFilterModel.fromEntity(filter),
        page: page,
        cancelToken: token,
      )).toEntity(),
    ),
  );

  @override
  Future<Either<CandidateSearchFailure, List<CountryEntity>>>
  getTopCountries() => _runCall(remoteDataSource.getTopCountries);

  @override
  Future<Either<CandidateSearchFailure, List<ProfessionEntity>>>
  getPopularProfessions() => _runCall(remoteDataSource.getPopularProfessions);

  @override
  void invalidateLookupsCache() {
    _lookupCacheGeneration++;
    _cachedLookups = null;
    _cachedLanguage = null;
  }

  @override
  Future<Either<CandidateSearchFailure, CandidateSearchLookupsEntity>>
  getLookups() async {
    // Capture language & cache generation at fetch start so a mid-fetch locale
    // switch cannot populate cache under the wrong language.
    final requestLang = currentLanguage();
    final requestGen = _lookupCacheGeneration;
    final cached = _cachedLookups;
    if (cached != null && _cachedLanguage == requestLang) {
      return Right(cached);
    }

    final (countriesRes, professionsRes) = await (
      getTopCountries(),
      getPopularProfessions(),
    ).wait;

    final combined =
        Either<CandidateSearchFailure, CandidateSearchLookupsEntity>.Do(($) {
          final topCountries = $(countriesRes);
          final popularProfessions = $(professionsRes);
          return CandidateSearchLookupsEntity(
            topCountries: topCountries,
            popularProfessions: popularProfessions,
          );
        });

    return combined.map((lookups) {
      if (requestGen == _lookupCacheGeneration &&
          currentLanguage() == requestLang) {
        _cachedLookups = lookups;
        _cachedLanguage = requestLang;
      }
      return lookups;
    });
  }

  Future<Either<CandidateSearchFailure, T>> _runCall<T>(
    Future<T> Function() call, {
    CandidateSearchFailure formatFailure =
        const CandidateSearchFailure.invalidResponse(),
  }) async {
    try {
      return Right(await call());
    } on ServerException catch (e) {
      return Left(_mapServerException(e));
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) {
        return const Left(CandidateSearchFailure.cancelled());
      }
      if (e.type == DioExceptionType.connectionTimeout ||
          e.type == DioExceptionType.receiveTimeout ||
          e.type == DioExceptionType.sendTimeout ||
          e.type == DioExceptionType.connectionError) {
        return const Left(CandidateSearchFailure.network());
      }
      final failure = mapDioExceptionToFailure(e);
      return Left(_mapServerException(failure.serverException));
    } on FormatException catch (_) {
      return Left(formatFailure);
    } on Object catch (_) {
      return const Left(CandidateSearchFailure.server());
    }
  }

  static CandidateSearchFailure _mapServerException(ServerException e) {
    if (e is CancelledException) return const CandidateSearchFailure.cancelled();
    if (e is NetworkException) return const CandidateSearchFailure.network();
    if (e is NotFoundException || e.statusCode == 404) {
      return const CandidateSearchFailure.notFound();
    }
    return CandidateSearchFailure.server(
      statusCode: e.statusCode,
      backendMessage: e.message.trim().isNotEmpty ? e.message : null,
    );
  }

  Future<Either<CandidateSearchFailure, T>> _withCancelToken<T>(
    RequestCancellation? cancellation,
    Future<Either<CandidateSearchFailure, T>> Function(CancelToken? token)
    action,
  ) async {
    if (cancellation == null) return action(null);
    if (cancellation.isCancelled) {
      return const Left(CandidateSearchFailure.cancelled());
    }
    final token = CancelToken();
    void onCancel() {
      if (!token.isCancelled) {
        token.cancel(cancellation.reason ?? 'cancelled');
      }
    }

    cancellation.addListener(onCancel);
    try {
      return await action(token);
    } finally {
      cancellation.removeListener(onCancel);
    }
  }
}
