import 'dart:io';

import 'package:dio/dio.dart';
import 'package:m_kemet/src/core/error/exceptions.dart';
import 'package:m_kemet/src/core/network/api_endpoints.dart';
import 'package:m_kemet/src/core/network/dio_client.dart';
import 'package:m_kemet/src/features/auth/data/models/country_model.dart';
import 'package:m_kemet/src/features/auth/data/models/gender_model.dart';
import 'package:m_kemet/src/features/auth/domain/entities/country_entity.dart';
import 'package:m_kemet/src/features/auth/domain/entities/gender_entity.dart';
import 'package:m_kemet/src/features/job_seeker/data/models/candidate_document_model.dart';
import 'package:m_kemet/src/features/job_seeker/data/models/candidate_profile_detail_model.dart';
import 'package:m_kemet/src/features/job_seeker/data/models/candidate_profile_update_request.dart';
import 'package:m_kemet/src/features/job_seeker/data/models/company_listing_model.dart';
import 'package:m_kemet/src/features/job_seeker/data/models/contact_request_model.dart';
import 'package:m_kemet/src/features/job_seeker/data/models/experience_level_model.dart';
import 'package:m_kemet/src/features/job_seeker/data/models/profession_model.dart';
import 'package:m_kemet/src/features/job_seeker/data/models/qualification_model.dart';
import 'package:m_kemet/src/features/job_seeker/domain/entities/candidate_document_entity.dart';
import 'package:m_kemet/src/features/job_seeker/domain/entities/candidate_profile_detail_entity.dart';
import 'package:m_kemet/src/features/job_seeker/domain/entities/company_listing_entity.dart';
import 'package:m_kemet/src/features/job_seeker/domain/entities/experience_level_entity.dart';
import 'package:m_kemet/src/features/job_seeker/domain/entities/paginated_companies_entity.dart';
import 'package:m_kemet/src/features/job_seeker/domain/entities/profession_entity.dart';
import 'package:m_kemet/src/features/job_seeker/domain/entities/qualification_entity.dart';

abstract class JobSeekerRemoteDataSource {
  Future<List<ProfessionEntity>> fetchProfessions();
  Future<List<ExperienceLevelEntity>> fetchExperienceLevels();
  Future<List<QualificationEntity>> fetchQualifications();
  Future<List<CountryEntity>> fetchCountries();
  Future<List<GenderEntity>> fetchGenders();
  Future<CandidateProfileDetailEntity> fetchCandidateProfile({
    CancelToken? cancelToken,
  });
  Future<CandidateProfileDetailEntity> updateCandidateProfile(
    CandidateProfileUpdateRequest request,
  );
  Future<List<ContactRequestModel>> fetchMyContactRequests();
  Future<PaginatedCompaniesEntity> fetchCompanies({
    int page = 1,
    int perPage = 10,
    CancelToken? cancelToken,
  });
  Future<CompanyListingEntity> fetchCompanyDetail(
    int id, {
    CancelToken? cancelToken,
  });
  Future<void> applyToCompany(int companyId, {String? notes});
  Future<CandidateDocumentEntity> uploadDocument({
    required String documentType,
    required File file,
    void Function(int sent, int total)? onSendProgress,
  });
  Future<CandidateDocumentEntity> uploadIntroVideo({
    required File videoFile,
    int? durationSeconds,
    void Function(int sent, int total)? onSendProgress,
  });
}

class JobSeekerRemoteDataSourceImpl implements JobSeekerRemoteDataSource {
  final DioClient _dioClient;

  JobSeekerRemoteDataSourceImpl(this._dioClient);

  @override
  Future<List<ProfessionEntity>> fetchProfessions() async {
    final response = await _dioClient.dio.get<dynamic>(
      ApiEndpoints.professions,
    );
    final data = response.data;
    if (data is Map<String, dynamic> && data['data'] is List) {
      return (data['data'] as List)
          .map((item) => ProfessionModel.fromJson(item as Map<String, dynamic>))
          .toList();
    } else if (data is List) {
      return data
          .map((item) => ProfessionModel.fromJson(item as Map<String, dynamic>))
          .toList();
    }
    return [];
  }

  @override
  Future<List<ExperienceLevelEntity>> fetchExperienceLevels() async {
    final response = await _dioClient.dio.get<dynamic>(
      ApiEndpoints.experienceLevels,
    );
    final data = response.data;
    if (data is Map<String, dynamic> && data['data'] is List) {
      return (data['data'] as List)
          .map(
            (item) =>
                ExperienceLevelModel.fromJson(item as Map<String, dynamic>),
          )
          .toList();
    } else if (data is List) {
      return data
          .map(
            (item) =>
                ExperienceLevelModel.fromJson(item as Map<String, dynamic>),
          )
          .toList();
    }
    return [];
  }

  @override
  Future<List<QualificationEntity>> fetchQualifications() async {
    final response = await _dioClient.dio.get<dynamic>(
      ApiEndpoints.qualifications,
    );
    final data = response.data;
    if (data is Map<String, dynamic>) {
      final innerData = data['data'];
      if (innerData is Map<String, dynamic> &&
          innerData['qualifications'] is List) {
        return (innerData['qualifications'] as List)
            .map(
              (item) =>
                  QualificationModel.fromJson(item as Map<String, dynamic>),
            )
            .toList();
      } else if (innerData is List) {
        return innerData
            .map(
              (item) =>
                  QualificationModel.fromJson(item as Map<String, dynamic>),
            )
            .toList();
      } else if (data['qualifications'] is List) {
        return (data['qualifications'] as List)
            .map(
              (item) =>
                  QualificationModel.fromJson(item as Map<String, dynamic>),
            )
            .toList();
      }
    } else if (data is List) {
      return data
          .map(
            (item) => QualificationModel.fromJson(item as Map<String, dynamic>),
          )
          .toList();
    }
    return [];
  }

  @override
  Future<List<CountryEntity>> fetchCountries() async {
    final response = await _dioClient.dio.get<dynamic>(ApiEndpoints.countries);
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
  }

  @override
  Future<List<GenderEntity>> fetchGenders() async {
    final response = await _dioClient.dio.get<dynamic>(ApiEndpoints.genders);
    final data = response.data;
    if (data is Map<String, dynamic> && data['data'] is List) {
      return (data['data'] as List)
          .map((item) => GenderModel.fromJson(item as Map<String, dynamic>))
          .toList();
    } else if (data is List) {
      return data
          .map((item) => GenderModel.fromJson(item as Map<String, dynamic>))
          .toList();
    }
    return [];
  }

  @override
  Future<CandidateProfileDetailEntity> fetchCandidateProfile({
    CancelToken? cancelToken,
  }) async {
    final response = await _dioClient.dio.get<dynamic>(
      ApiEndpoints.candidateMyDocument,
      cancelToken: cancelToken,
    );
    if (response.data is Map<String, dynamic>) {
      return CandidateProfileDetailModel.fromJson(
        response.data as Map<String, dynamic>,
      );
    }
    throw const ServerException(500, 'Invalid response from server', null);
  }

  @override
  Future<CandidateProfileDetailEntity> updateCandidateProfile(
    CandidateProfileUpdateRequest request,
  ) async {
    final response = await _dioClient.dio.put<dynamic>(
      ApiEndpoints.candidateUpdateDocument,
      data: request.toJson(),
    );
    if (response.data is Map<String, dynamic>) {
      return CandidateProfileDetailModel.fromJson(
        response.data as Map<String, dynamic>,
      );
    }
    throw const ServerException(500, 'Invalid response from server', null);
  }

  @override
  Future<CandidateDocumentEntity> uploadDocument({
    required String documentType,
    required File file,
    void Function(int sent, int total)? onSendProgress,
  }) async {
    final fileName = _extractFileName(file.path);
    final formData = FormData.fromMap({
      'document_type': documentType,
      'file': await MultipartFile.fromFile(
        file.path,
        filename: fileName,
        contentType: _mediaTypeForFile(fileName),
      ),
    });

    final response = await _dioClient.dio.post<dynamic>(
      ApiEndpoints.candidateDocuments,
      data: formData,
      options: Options(
        sendTimeout: const Duration(minutes: 5),
        receiveTimeout: const Duration(minutes: 5),
      ),
      onSendProgress: onSendProgress,
    );

    if (response.data is Map<String, dynamic>) {
      final map = response.data as Map<String, dynamic>;
      final docData = map['data'] is Map<String, dynamic>
          ? map['data'] as Map<String, dynamic>
          : map;
      return CandidateDocumentModel.fromJson(docData);
    }
    throw const ServerException(500, 'Failed to upload document', null);
  }

  @override
  Future<CandidateDocumentEntity> uploadIntroVideo({
    required File videoFile,
    int? durationSeconds,
    void Function(int sent, int total)? onSendProgress,
  }) async {
    final fileName = _extractFileName(videoFile.path);
    final mapData = <String, dynamic>{
      'video': await MultipartFile.fromFile(
        videoFile.path,
        filename: fileName,
        contentType: _mediaTypeForFile(
          fileName,
          fallback: DioMediaType('video', 'mp4'),
        ),
      ),
    };
    if (durationSeconds != null) {
      mapData['duration_seconds'] = durationSeconds;
    }

    final formData = FormData.fromMap(mapData);

    final response = await _dioClient.dio.post<dynamic>(
      ApiEndpoints.candidateVideo,
      data: formData,
      options: Options(
        sendTimeout: const Duration(minutes: 10),
        receiveTimeout: const Duration(minutes: 10),
      ),
      onSendProgress: onSendProgress,
    );

    if (response.data is Map<String, dynamic>) {
      final map = response.data as Map<String, dynamic>;
      final videoData = map['data'] is Map<String, dynamic>
          ? map['data'] as Map<String, dynamic>
          : map;
      return CandidateDocumentModel.fromJson(videoData);
    }
    throw const ServerException(500, 'Failed to upload video', null);
  }

  @override
  Future<List<ContactRequestModel>> fetchMyContactRequests() async {
    final response = await _dioClient.dio.get<dynamic>(
      ApiEndpoints.candidateMyApplications,
      queryParameters: const {'per_page': 50, 'page': 1},
    );
    final data = response.data;
    List<dynamic>? rawList;
    if (data is Map<String, dynamic>) {
      final inner = data['data'];
      if (inner is List) {
        rawList = inner;
      } else if (inner is Map<String, dynamic> && inner['data'] is List) {
        rawList = inner['data'] as List;
      }
    } else if (data is List) {
      rawList = data;
    }
    if (rawList != null) {
      return rawList
          .whereType<Map<String, dynamic>>()
          .map(ContactRequestModel.fromJson)
          .toList();
    }
    return [];
  }

  @override
  Future<void> applyToCompany(int companyId, {String? notes}) async {
    final trimmed = notes?.trim();
    await _dioClient.dio.post<dynamic>(
      ApiEndpoints.candidateApplyToCompany(companyId),
      data: (trimmed != null && trimmed.isNotEmpty)
          ? <String, dynamic>{'notes': trimmed}
          : const <String, dynamic>{},
    );
  }

  @override
  Future<PaginatedCompaniesEntity> fetchCompanies({
    int page = 1,
    int perPage = 10,
    CancelToken? cancelToken,
  }) async {
    final response = await _dioClient.dio.get<dynamic>(
      ApiEndpoints.companies,
      queryParameters: {'page': page, 'per_page': perPage},
      cancelToken: cancelToken,
    );
    return _parsePaginatedCompanies(response.data, page, perPage);
  }

  @override
  Future<CompanyListingEntity> fetchCompanyDetail(
    int id, {
    CancelToken? cancelToken,
  }) async {
    final response = await _dioClient.dio.get<dynamic>(
      ApiEndpoints.companyDetail(id),
      cancelToken: cancelToken,
    );
    final data = response.data;
    if (data is Map<String, dynamic>) {
      final inner = data['data'];
      if (inner is Map<String, dynamic>) {
        return CompanyListingModel.fromJson(inner);
      }
      if (data.containsKey('id') || data.containsKey('company_name')) {
        return CompanyListingModel.fromJson(data);
      }
    }
    throw const ServerException(500, 'Invalid response from server', null);
  }

  PaginatedCompaniesEntity _parsePaginatedCompanies(
    Object? data,
    int requestedPage,
    int requestedPerPage,
  ) {
    var companies = <CompanyListingEntity>[];
    var currentPage = requestedPage;
    int? lastPage;
    int? total;
    bool? hasNextPage;

    if (data is Map<String, dynamic>) {
      final dataField = data['data'];
      final nestedData = dataField is Map<String, dynamic> ? dataField : null;

      if (dataField is List) {
        companies = dataField
            .whereType<Map<String, dynamic>>()
            .map(CompanyListingModel.fromJson)
            .toList();
      } else if (nestedData != null && nestedData['data'] is List) {
        companies = (nestedData['data'] as List)
            .whereType<Map<String, dynamic>>()
            .map(CompanyListingModel.fromJson)
            .toList();
      }

      final pagination = data['pagination'] is Map<String, dynamic>
          ? data['pagination'] as Map<String, dynamic>
          : (data['meta'] is Map<String, dynamic>
                ? data['meta'] as Map<String, dynamic>
                : nestedData ?? data);

      currentPage =
          int.tryParse(pagination['current_page']?.toString() ?? '') ??
          requestedPage;
      lastPage = int.tryParse(pagination['last_page']?.toString() ?? '');
      total = int.tryParse(pagination['total']?.toString() ?? '');

      final links = data['links'];
      if (links is Map<String, dynamic>) {
        hasNextPage = links['next'] != null;
      } else if (pagination['next_page_url'] != null) {
        hasNextPage = true;
      }
    } else if (data is List) {
      companies = data
          .whereType<Map<String, dynamic>>()
          .map(CompanyListingModel.fromJson)
          .toList();
    }

    final bool hasMore;
    if (hasNextPage != null) {
      hasMore = hasNextPage;
    } else if (lastPage != null) {
      hasMore = currentPage < lastPage;
    } else {
      hasMore = companies.isNotEmpty && companies.length >= requestedPerPage;
    }

    return PaginatedCompaniesEntity(
      companies: companies,
      currentPage: currentPage,
      lastPage: lastPage,
      total: total,
      hasMore: hasMore,
    );
  }

  static String _extractFileName(String path) =>
      path.split(RegExp(r'[/\\]')).last;

  static DioMediaType? _mediaTypeForFile(
    String fileName, {
    DioMediaType? fallback,
  }) {
    final dot = fileName.lastIndexOf('.');
    if (dot == -1 || dot == fileName.length - 1) return fallback;
    final ext = fileName.substring(dot + 1).toLowerCase();
    return switch (ext) {
      'jpg' || 'jpeg' => DioMediaType('image', 'jpeg'),
      'png' => DioMediaType('image', 'png'),
      'webp' => DioMediaType('image', 'webp'),
      'gif' => DioMediaType('image', 'gif'),
      'heic' => DioMediaType('image', 'heic'),
      'heif' => DioMediaType('image', 'heif'),
      'pdf' => DioMediaType('application', 'pdf'),
      'doc' => DioMediaType('application', 'msword'),
      'docx' => DioMediaType(
        'application',
        'vnd.openxmlformats-officedocument.wordprocessingml.document',
      ),
      'mp4' || 'm4v' => DioMediaType('video', 'mp4'),
      'mov' => DioMediaType('video', 'quicktime'),
      'avi' => DioMediaType('video', 'x-msvideo'),
      'webm' => DioMediaType('video', 'webm'),
      '3gp' => DioMediaType('video', '3gpp'),
      'mkv' => DioMediaType('video', 'x-matroska'),
      _ => fallback,
    };
  }
}
