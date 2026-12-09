import 'package:dio/dio.dart';
import 'package:m_kemet/src/core/network/api_endpoints.dart';
import 'package:m_kemet/src/core/network/dio_client.dart';
import 'package:m_kemet/src/features/auth/data/models/country_model.dart';
import 'package:m_kemet/src/features/auth/domain/entities/country_entity.dart';
import 'package:m_kemet/src/features/candidate_search/domain/entities/candidate_search_filter_entity.dart';
import 'package:m_kemet/src/features/company/data/models/candidate_model.dart';
import 'package:m_kemet/src/features/company/domain/entities/candidate_entity.dart';
import 'package:m_kemet/src/features/job_seeker/data/models/profession_model.dart';
import 'package:m_kemet/src/features/job_seeker/domain/entities/profession_entity.dart';

class PaginatedCandidatesModelResult {
  final List<CandidateEntity> candidates;
  final int currentPage;
  final int? lastPage;
  final int? total;
  final bool hasMore;

  const PaginatedCandidatesModelResult({
    required this.candidates,
    required this.currentPage,
    required this.hasMore,
    this.lastPage,
    this.total,
  });
}

abstract class CandidateSearchRemoteDataSource {
  Future<PaginatedCandidatesModelResult> getInitialCandidates({
    int page = 1,
    int perPage = 10,
    CancelToken? cancelToken,
  });
  Future<PaginatedCandidatesModelResult> searchCandidates(
    String query, {
    int page = 1,
    int perPage = 10,
    CancelToken? cancelToken,
  });
  Future<PaginatedCandidatesModelResult> filterCandidates(
    CandidateSearchFilterEntity filter, {
    int page = 1,
    int perPage = 10,
    CancelToken? cancelToken,
  });
  Future<List<CountryEntity>> getTopCountries();
  Future<List<ProfessionEntity>> getPopularProfessions();
}

class CandidateSearchRemoteDataSourceImpl
    implements CandidateSearchRemoteDataSource {
  final DioClient _dioClient;

  CandidateSearchRemoteDataSourceImpl(this._dioClient);

  PaginatedCandidatesModelResult _parsePaginatedCandidates(
    Object? data,
    int requestedPage,
    int requestedPerPage,
  ) {
    var candidates = <CandidateEntity>[];
    var currentPage = requestedPage;
    int? lastPage;
    int? total;
    bool? hasNextPage;

    if (data is Map<String, dynamic>) {
      final dataField = data['data'];
      final nestedData = dataField is Map<String, dynamic> ? dataField : null;

      // 1. Extract candidates list
      if (dataField is List) {
        candidates = dataField
            .map(
              (item) => CandidateModel.fromJson(item as Map<String, dynamic>),
            )
            .toList();
      } else if (nestedData != null && nestedData['data'] is List) {
        candidates = (nestedData['data'] as List)
            .map(
              (item) => CandidateModel.fromJson(item as Map<String, dynamic>),
            )
            .toList();
      } else if (data['candidates'] is List) {
        candidates = (data['candidates'] as List)
            .map(
              (item) => CandidateModel.fromJson(item as Map<String, dynamic>),
            )
            .toList();
      }

      // 2. Extract pagination metadata
      final meta = data['meta'] is Map<String, dynamic>
          ? data['meta'] as Map<String, dynamic>
          : nestedData ?? data;

      currentPage =
          int.tryParse(meta['current_page']?.toString() ?? '') ?? requestedPage;
      lastPage = int.tryParse(meta['last_page']?.toString() ?? '');
      total = int.tryParse(meta['total']?.toString() ?? '');

      final links = data['links'];
      if (links is Map<String, dynamic>) {
        hasNextPage = links['next'] != null;
      } else if (meta['next_page_url'] != null) {
        hasNextPage = true;
      }
    } else if (data is List) {
      candidates = data
          .map((item) => CandidateModel.fromJson(item as Map<String, dynamic>))
          .toList();
    }

    final bool hasMore;
    if (hasNextPage != null) {
      hasMore = hasNextPage;
    } else if (lastPage != null) {
      hasMore = currentPage < lastPage;
    } else {
      hasMore = candidates.isNotEmpty && candidates.length >= requestedPerPage;
    }

    return PaginatedCandidatesModelResult(
      candidates: candidates,
      currentPage: currentPage,
      lastPage: lastPage,
      total: total,
      hasMore: hasMore,
    );
  }

  @override
  Future<PaginatedCandidatesModelResult> getInitialCandidates({
    int page = 1,
    int perPage = 10,
    CancelToken? cancelToken,
  }) async {
    final response = await _dioClient.dio.get<dynamic>(
      ApiEndpoints.jobSeekers,
      queryParameters: {'page': page, 'per_page': perPage},
      cancelToken: cancelToken,
    );
    return _parsePaginatedCandidates(response.data, page, perPage);
  }

  @override
  Future<PaginatedCandidatesModelResult> searchCandidates(
    String query, {
    int page = 1,
    int perPage = 10,
    CancelToken? cancelToken,
  }) async {
    final trimmed = query.trim();
    if (trimmed.isEmpty) {
      return getInitialCandidates(
        page: page,
        perPage: perPage,
        cancelToken: cancelToken,
      );
    }

    try {
      final response = await _dioClient.dio.get<dynamic>(
        ApiEndpoints.jobSeekersSearch,
        queryParameters: {
          'keyword': trimmed,
          'search': trimmed,
          'q': trimmed,
          'page': page,
          'per_page': perPage,
        },
        cancelToken: cancelToken,
      );
      return _parsePaginatedCandidates(response.data, page, perPage);
    } on DioException catch (e) {
      // If backend search endpoint 404s or fallback is needed, fallback to /api/job-seekers?search=
      if (e.response?.statusCode == 404) {
        final fallbackResponse = await _dioClient.dio.get<dynamic>(
          ApiEndpoints.jobSeekers,
          queryParameters: {
            'search': trimmed,
            'page': page,
            'per_page': perPage,
          },
          cancelToken: cancelToken,
        );
        return _parsePaginatedCandidates(fallbackResponse.data, page, perPage);
      }
      rethrow;
    }
  }

  @override
  Future<PaginatedCandidatesModelResult> filterCandidates(
    CandidateSearchFilterEntity filter, {
    int page = 1,
    int perPage = 10,
    CancelToken? cancelToken,
  }) async {
    final queryParams = Map<String, dynamic>.from(filter.toFilterQueryParams());
    queryParams['page'] = page;
    queryParams['per_page'] = perPage;

    if (filter.toFilterQueryParams().isEmpty) {
      return getInitialCandidates(
        page: page,
        perPage: perPage,
        cancelToken: cancelToken,
      );
    }

    try {
      final response = await _dioClient.dio.get<dynamic>(
        ApiEndpoints.jobSeekersFilter,
        queryParameters: queryParams,
        cancelToken: cancelToken,
      );
      return _parsePaginatedCandidates(response.data, page, perPage);
    } on DioException catch (e) {
      // If backend filter endpoint 404s, fallback to /api/job-seekers with query parameters
      if (e.response?.statusCode == 404) {
        final fallbackResponse = await _dioClient.dio.get<dynamic>(
          ApiEndpoints.jobSeekers,
          queryParameters: queryParams,
          cancelToken: cancelToken,
        );
        return _parsePaginatedCandidates(fallbackResponse.data, page, perPage);
      }
      rethrow;
    }
  }

  @override
  Future<List<CountryEntity>> getTopCountries() async {
    try {
      final response = await _dioClient.dio.get<dynamic>(
        ApiEndpoints.countriesTop6,
      );
      final data = response.data;
      if (data is Map<String, dynamic> && data['data'] is List) {
        return (data['data'] as List)
            .map((item) => CountryModel.fromJson(item as Map<String, dynamic>))
            .toList();
      } else if (data is List) {
        return data
            .map((item) => CountryModel.fromJson(item as Map<String, dynamic>))
            .toList();
      }
      return [];
    } on DioException catch (e) {
      // Fallback to /api/countries if top-6 is not yet deployed on test environment
      if (e.response?.statusCode == 404) {
        final fallback = await _dioClient.dio.get<dynamic>(
          ApiEndpoints.countries,
        );
        final data = fallback.data;
        var list = <CountryEntity>[];
        if (data is Map<String, dynamic> && data['data'] is List) {
          list = (data['data'] as List)
              .map(
                (item) => CountryModel.fromJson(item as Map<String, dynamic>),
              )
              .toList();
        } else if (data is List) {
          list = data
              .map(
                (item) => CountryModel.fromJson(item as Map<String, dynamic>),
              )
              .toList();
        }
        return list.take(6).toList();
      }
      rethrow;
    }
  }

  @override
  Future<List<ProfessionEntity>> getPopularProfessions() async {
    try {
      final response = await _dioClient.dio.get<dynamic>(
        ApiEndpoints.professionsPopular,
      );
      final data = response.data;
      if (data is Map<String, dynamic> && data['data'] is List) {
        return (data['data'] as List)
            .map(
              (item) => ProfessionModel.fromJson(item as Map<String, dynamic>),
            )
            .toList();
      } else if (data is List) {
        return data
            .map(
              (item) => ProfessionModel.fromJson(item as Map<String, dynamic>),
            )
            .toList();
      }
      return [];
    } on DioException catch (e) {
      // Fallback to /api/professions if popular endpoint is not yet deployed
      if (e.response?.statusCode == 404) {
        final fallback = await _dioClient.dio.get<dynamic>(
          ApiEndpoints.professions,
        );
        final data = fallback.data;
        var list = <ProfessionEntity>[];
        if (data is Map<String, dynamic> && data['data'] is List) {
          list = (data['data'] as List)
              .map(
                (item) =>
                    ProfessionModel.fromJson(item as Map<String, dynamic>),
              )
              .toList();
        } else if (data is List) {
          list = data
              .map(
                (item) =>
                    ProfessionModel.fromJson(item as Map<String, dynamic>),
              )
              .toList();
        }
        return list.take(10).toList();
      }
      rethrow;
    }
  }
}
