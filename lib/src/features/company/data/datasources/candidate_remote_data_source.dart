import 'package:m_kemet/src/core/error/exceptions.dart';
import 'package:m_kemet/src/core/network/api_endpoints.dart';
import 'package:m_kemet/src/core/network/dio_client.dart';
import 'package:m_kemet/src/features/company/data/models/candidate_model.dart';
import 'package:m_kemet/src/features/company/data/models/company_contact_request_model.dart';
import 'package:m_kemet/src/features/company/domain/entities/candidate_entity.dart';
import 'package:m_kemet/src/features/company/domain/entities/candidate_filter_entity.dart';

abstract class CandidateRemoteDataSource {
  Future<List<CandidateEntity>> getCandidates({String? search});
  Future<List<CandidateEntity>> filterCandidates(CandidateFilterEntity filter);
  Future<List<CandidateEntity>> getSavedCandidates();
  Future<CandidateEntity> toggleSaveCandidate(String candidateId);
  Future<CandidateEntity> getCandidateDetail(String candidateId);
  Future<Map<String, dynamic>> sendContactRequest(String candidateId);
  Future<List<CompanyContactRequestModel>> getCompanyContactRequests();
}

class CandidateRemoteDataSourceImpl implements CandidateRemoteDataSource {
  final DioClient _dioClient;

  CandidateRemoteDataSourceImpl(this._dioClient);

  @override
  Future<List<CandidateEntity>> getCandidates({String? search}) async {
    final response = await _dioClient.dio.get<dynamic>(
      ApiEndpoints.jobSeekers,
      queryParameters: search != null && search.trim().isNotEmpty
          ? {'search': search.trim()}
          : null,
    );

    final body = response.data;
    if (body is Map<String, dynamic>) {
      final rawData = body['data'];
      if (rawData is List) {
        final models = rawData
            .map(
              (item) => CandidateModel.fromJson(item as Map<String, dynamic>),
            )
            .toList();

        // If candidate list response lacks experience_level and has 0 years,
        // enrich from detail endpoint in parallel so list card matches profile exactly
        return Future.wait(
          models.map((model) async {
            if (model.experienceYears.isEmpty) {
              try {
                final detail = await getCandidateDetail(model.id);
                if (detail.experienceYears.isNotEmpty) {
                  return model.copyWith(
                    experienceYears: detail.experienceYears,
                    bio: detail.bio.isNotEmpty ? detail.bio : model.bio,
                    currentCountry: detail.currentCountry.isNotEmpty
                        ? detail.currentCountry
                        : model.currentCountry,
                    targetCountries: detail.targetCountries.isNotEmpty
                        ? detail.targetCountries
                        : model.targetCountries,
                    profession: detail.profession.isNotEmpty
                        ? detail.profession
                        : model.profession,
                  );
                }
              } on Object catch (_) {}
            }
            return model;
          }),
        );
      }
    }
    throw const ServerException(500, 'Invalid response from server', null);
  }

  @override
  Future<CandidateEntity> getCandidateDetail(String candidateId) async {
    final response = await _dioClient.dio.get<dynamic>(
      '${ApiEndpoints.jobSeekers}/$candidateId',
    );
    final body = response.data;
    if (body is Map<String, dynamic>) {
      final data = body['data'];
      if (data is Map<String, dynamic>) {
        final candidateJson = data['candidate'] is Map<String, dynamic>
            ? Map<String, dynamic>.from(data['candidate'] as Map)
            : Map<String, dynamic>.from(data);

        // Merge root-level contact request information if present
        for (final key in [
          'contact_request',
          'has_contact_request',
          'is_contact_requested',
          'already_sent',
          'application',
          'can_contact',
          'can_send_contact_request',
          'status',
          'status_label',
          'contact_request_status',
        ]) {
          if (data.containsKey(key) && !candidateJson.containsKey(key)) {
            candidateJson[key] = data[key];
          }
        }
        return CandidateModel.fromJson(candidateJson);
      }
    }
    throw const ServerException(500, 'Invalid response from server', null);
  }

  @override
  Future<List<CandidateEntity>> filterCandidates(
    CandidateFilterEntity filter,
  ) async => getCandidates(search: filter.searchQuery);

  @override
  Future<List<CandidateEntity>> getSavedCandidates() async {
    final response = await _dioClient.dio.get<dynamic>(ApiEndpoints.bookmarks);
    final body = response.data;
    if (body is Map<String, dynamic>) {
      final rawData = body['data'];
      if (rawData is List) {
        final models = rawData.map((item) {
          final map = Map<String, dynamic>.from(item as Map);
          map['is_bookmarked'] = true;
          return CandidateModel.fromJson(map);
        }).toList();

        return Future.wait(
          models.map((model) async {
            if (model.experienceYears.isEmpty) {
              try {
                final detail = await getCandidateDetail(model.id);
                if (detail.experienceYears.isNotEmpty) {
                  return model.copyWith(
                    experienceYears: detail.experienceYears,
                    bio: detail.bio.isNotEmpty ? detail.bio : model.bio,
                    currentCountry: detail.currentCountry.isNotEmpty
                        ? detail.currentCountry
                        : model.currentCountry,
                    targetCountries: detail.targetCountries.isNotEmpty
                        ? detail.targetCountries
                        : model.targetCountries,
                    profession: detail.profession.isNotEmpty
                        ? detail.profession
                        : model.profession,
                    isSaved: true,
                  );
                }
              } on Object catch (_) {}
            }
            return model.copyWith(isSaved: true);
          }),
        );
      }
    }
    throw const ServerException(500, 'Invalid response from server', null);
  }

  @override
  Future<CandidateEntity> toggleSaveCandidate(String candidateId) async {
    final response = await _dioClient.dio.post<dynamic>(
      ApiEndpoints.jobSeekerBookmark(candidateId),
    );

    var isBookmarked = false;
    final body = response.data;
    if (body is Map<String, dynamic>) {
      final data = body['data'];
      if (data is Map<String, dynamic> && data['is_bookmarked'] is bool) {
        isBookmarked = data['is_bookmarked'] as bool;
      } else if (body['message']?.toString().toLowerCase().contains('added') ??
          false) {
        isBookmarked = true;
      }
    }

    return CandidateEntity(
      id: candidateId,
      name: '',
      profession: '',
      isSaved: isBookmarked,
    );
  }

  @override
  Future<Map<String, dynamic>> sendContactRequest(String candidateId) async {
    final response = await _dioClient.dio.post<dynamic>(
      ApiEndpoints.jobSeekerContactRequest(candidateId),
    );
    if (response.data is Map<String, dynamic>) {
      return response.data as Map<String, dynamic>;
    }
    throw const ServerException(500, 'Invalid response from server', null);
  }

  @override
  Future<List<CompanyContactRequestModel>> getCompanyContactRequests() async {
    final response = await _dioClient.dio.get<dynamic>(ApiEndpoints.myRequests);
    final body = response.data;
    if (body is Map<String, dynamic>) {
      final rawData = body['data'];
      if (rawData is List) {
        return rawData
            .map(
              (item) => CompanyContactRequestModel.fromJson(
                item as Map<String, dynamic>,
              ),
            )
            .toList();
      }
    }
    return [];
  }
}
