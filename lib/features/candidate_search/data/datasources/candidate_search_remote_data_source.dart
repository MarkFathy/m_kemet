import 'package:dio/dio.dart';
import 'package:m_kemet/core/network/api_endpoints.dart';
import 'package:m_kemet/core/network/dio_client.dart';
import 'package:m_kemet/features/candidate_search/data/models/search/candidate_search_filter_model.dart';
import 'package:m_kemet/features/candidate_search/data/models/search/paginated_candidates_model.dart';
import 'package:m_kemet/shared/data/models/country_model.dart';
import 'package:m_kemet/shared/data/models/profession_model.dart';
import 'package:m_kemet/shared/domain/entities/country_entity.dart';
import 'package:m_kemet/shared/domain/entities/profession_entity.dart';

abstract interface class CandidateSearchRemoteDataSource {
  Future<PaginatedCandidatesModel> getInitialCandidates({
    int page = 1,
    int perPage = 10,
    CancelToken? cancelToken,
  });

  Future<PaginatedCandidatesModel> searchCandidates(
    String query, {
    int page = 1,
    int perPage = 10,
    CancelToken? cancelToken,
  });

  Future<PaginatedCandidatesModel> filterCandidates(
    CandidateSearchFilterModel filter, {
    int page = 1,
    int perPage = 10,
    CancelToken? cancelToken,
  });

  Future<List<CountryEntity>> getTopCountries();

  Future<List<ProfessionEntity>> getPopularProfessions();
}

final class CandidateSearchRemoteDataSourceImpl
    implements CandidateSearchRemoteDataSource {
  final DioClient _dioClient;

  CandidateSearchRemoteDataSourceImpl(this._dioClient);

  @override
  Future<PaginatedCandidatesModel> getInitialCandidates({
    int page = 1,
    int perPage = 10,
    CancelToken? cancelToken,
  }) async {
    final response = await _dioClient.dio.get<dynamic>(
      ApiEndpoints.jobSeekers,
      queryParameters: {'page': page, 'per_page': perPage},
      cancelToken: cancelToken,
    );
    return PaginatedCandidatesModel.fromApiResponse(
      response.data,
      requestedPage: page,
      requestedPerPage: perPage,
    );
  }

  @override
  Future<PaginatedCandidatesModel> searchCandidates(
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
      return PaginatedCandidatesModel.fromApiResponse(
        response.data,
        requestedPage: page,
        requestedPerPage: perPage,
      );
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
        return PaginatedCandidatesModel.fromApiResponse(
          fallbackResponse.data,
          requestedPage: page,
          requestedPerPage: perPage,
        );
      }
      rethrow;
    }
  }

  @override
  Future<PaginatedCandidatesModel> filterCandidates(
    CandidateSearchFilterModel filter, {
    int page = 1,
    int perPage = 10,
    CancelToken? cancelToken,
  }) async {
    final baseParams = filter.toQueryParams();
    if (baseParams.isEmpty) {
      return getInitialCandidates(
        page: page,
        perPage: perPage,
        cancelToken: cancelToken,
      );
    }

    final queryParams = Map<String, dynamic>.from(baseParams)
      ..['page'] = page
      ..['per_page'] = perPage;

    try {
      final response = await _dioClient.dio.get<dynamic>(
        ApiEndpoints.jobSeekersFilter,
        queryParameters: queryParams,
        cancelToken: cancelToken,
      );
      return PaginatedCandidatesModel.fromApiResponse(
        response.data,
        requestedPage: page,
        requestedPerPage: perPage,
      );
    } on DioException catch (e) {
      // If backend filter endpoint 404s, fallback to /api/job-seekers with query parameters
      if (e.response?.statusCode == 404) {
        final fallbackResponse = await _dioClient.dio.get<dynamic>(
          ApiEndpoints.jobSeekers,
          queryParameters: queryParams,
          cancelToken: cancelToken,
        );
        return PaginatedCandidatesModel.fromApiResponse(
          fallbackResponse.data,
          requestedPage: page,
          requestedPerPage: perPage,
        );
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
      return _parseCountries(response.data);
    } on DioException catch (e) {
      // Fallback to /api/countries if top-6 is not yet deployed on test environment
      if (e.response?.statusCode == 404) {
        final fallback = await _dioClient.dio.get<dynamic>(
          ApiEndpoints.countries,
        );
        return _parseCountries(fallback.data).take(6).toList();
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
      return _parseProfessions(response.data);
    } on DioException catch (e) {
      // Fallback to /api/professions if popular endpoint is not yet deployed
      if (e.response?.statusCode == 404) {
        final fallback = await _dioClient.dio.get<dynamic>(
          ApiEndpoints.professions,
        );
        return _parseProfessions(fallback.data).take(10).toList();
      }
      rethrow;
    }
  }

  static List<CountryEntity> _parseCountries(Object? data) {
    if (data is Map<String, dynamic> && data['data'] is List) {
      return (data['data'] as List)
          .whereType<Map<String, dynamic>>()
          .map(CountryModel.fromJson)
          .toList();
    } else if (data is List) {
      return data
          .whereType<Map<String, dynamic>>()
          .map(CountryModel.fromJson)
          .toList();
    }
    return [];
  }

  static List<ProfessionEntity> _parseProfessions(Object? data) {
    if (data is Map<String, dynamic> && data['data'] is List) {
      return (data['data'] as List)
          .whereType<Map<String, dynamic>>()
          .map(ProfessionModel.fromJson)
          .toList();
    } else if (data is List) {
      return data
          .whereType<Map<String, dynamic>>()
          .map(ProfessionModel.fromJson)
          .toList();
    }
    return [];
  }
}
