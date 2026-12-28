import 'dart:io';

import 'package:dio/dio.dart';
import 'package:m_kemet/core/network/api_endpoints.dart';
import 'package:m_kemet/core/network/dio_client.dart';
import 'package:m_kemet/features/job_seeker/data/datasources/candidate_upload_form_data.dart';
import 'package:m_kemet/features/job_seeker/data/models/companies/company_listing_model.dart';
import 'package:m_kemet/features/job_seeker/data/models/companies/paginated_companies_model.dart';
import 'package:m_kemet/features/job_seeker/data/models/contact_requests/contact_request_model.dart';
import 'package:m_kemet/features/job_seeker/data/models/lookups/experience_level_model.dart';
import 'package:m_kemet/features/job_seeker/data/models/lookups/qualification_model.dart';
import 'package:m_kemet/features/job_seeker/data/models/profile/candidate_document_model.dart';
import 'package:m_kemet/features/job_seeker/data/models/profile/candidate_profile_detail_model.dart';
import 'package:m_kemet/features/job_seeker/data/models/profile/candidate_profile_update_request_model.dart';
import 'package:m_kemet/features/job_seeker/domain/usecases/shared/job_seeker_usecase.dart';
import 'package:m_kemet/shared/data/models/country_model.dart';
import 'package:m_kemet/shared/data/models/profession_model.dart';
import 'package:m_kemet/shared/domain/entities/country_entity.dart';
import 'package:m_kemet/shared/domain/entities/profession_entity.dart';

abstract interface class JobSeekerRemoteDataSource {
  Future<List<ProfessionEntity>> fetchProfessions();

  Future<List<ExperienceLevelModel>> fetchExperienceLevels();

  Future<List<QualificationModel>> fetchQualifications();

  Future<List<CountryEntity>> fetchCountries();

  Future<CandidateProfileDetailModel> fetchCandidateProfile({
    CancelToken? cancelToken,
  });

  Future<CandidateProfileDetailModel> updateCandidateProfile(
    CandidateProfileUpdateRequestModel request,
  );

  Future<List<ContactRequestModel>> fetchMyContactRequests();

  Future<PaginatedCompaniesModel> fetchCompanies({
    int page = 1,
    int perPage = 10,
    CancelToken? cancelToken,
  });

  Future<CompanyListingModel> fetchCompanyDetail(
    int id, {
    CancelToken? cancelToken,
  });

  Future<void> applyToCompany(int companyId, {String? notes});

  Future<CandidateDocumentModel> uploadDocument({
    required String documentType,
    required File file,
    UploadProgressCallback? onProgress,
    CancelToken? cancelToken,
  });

  Future<CandidateDocumentModel> uploadIntroVideo({
    required File videoFile,
    int? durationSeconds,
    UploadProgressCallback? onProgress,
    CancelToken? cancelToken,
  });
}

final class JobSeekerRemoteDataSourceImpl implements JobSeekerRemoteDataSource {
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

  @override
  Future<List<ExperienceLevelModel>> fetchExperienceLevels() async {
    final response = await _dioClient.dio.get<dynamic>(
      ApiEndpoints.experienceLevels,
    );
    final data = response.data;
    if (data is Map<String, dynamic> && data['data'] is List) {
      return (data['data'] as List)
          .whereType<Map<String, dynamic>>()
          .map(ExperienceLevelModel.fromJson)
          .toList();
    } else if (data is List) {
      return data
          .whereType<Map<String, dynamic>>()
          .map(ExperienceLevelModel.fromJson)
          .toList();
    }
    return [];
  }

  @override
  Future<List<QualificationModel>> fetchQualifications() async {
    final response = await _dioClient.dio.get<dynamic>(
      ApiEndpoints.qualifications,
    );
    final data = response.data;
    if (data is Map<String, dynamic>) {
      final innerData = data['data'];
      if (innerData is Map<String, dynamic> &&
          innerData['qualifications'] is List) {
        return (innerData['qualifications'] as List)
            .whereType<Map<String, dynamic>>()
            .map(QualificationModel.fromJson)
            .toList();
      } else if (innerData is List) {
        return innerData
            .whereType<Map<String, dynamic>>()
            .map(QualificationModel.fromJson)
            .toList();
      } else if (data['qualifications'] is List) {
        return (data['qualifications'] as List)
            .whereType<Map<String, dynamic>>()
            .map(QualificationModel.fromJson)
            .toList();
      }
    } else if (data is List) {
      return data
          .whereType<Map<String, dynamic>>()
          .map(QualificationModel.fromJson)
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

  @override
  Future<CandidateProfileDetailModel> fetchCandidateProfile({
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
    throw const FormatException('Invalid candidate profile payload');
  }

  @override
  Future<CandidateProfileDetailModel> updateCandidateProfile(
    CandidateProfileUpdateRequestModel request,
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
    throw const FormatException('Invalid candidate profile payload');
  }

  @override
  Future<CandidateDocumentModel> uploadDocument({
    required String documentType,
    required File file,
    UploadProgressCallback? onProgress,
    CancelToken? cancelToken,
  }) async {
    final formData = await CandidateUploadFormData.forDocument(
      documentType: documentType,
      file: file,
    );

    final response = await _dioClient.dio.post<dynamic>(
      ApiEndpoints.candidateDocuments,
      data: formData,
      cancelToken: cancelToken,
      options: Options(
        sendTimeout: const Duration(minutes: 5),
        receiveTimeout: const Duration(minutes: 5),
      ),
      onSendProgress: onProgress == null
          ? null
          : (sent, total) {
              if (total > 0) {
                onProgress((sent / total).clamp(0.0, 1.0));
              }
            },
    );

    if (response.data is Map<String, dynamic>) {
      final map = response.data as Map<String, dynamic>;
      final docData = map['data'] is Map<String, dynamic>
          ? map['data'] as Map<String, dynamic>
          : map;
      return CandidateDocumentModel.fromJson(docData);
    }
    throw const FormatException('Invalid document upload payload');
  }

  @override
  Future<CandidateDocumentModel> uploadIntroVideo({
    required File videoFile,
    int? durationSeconds,
    UploadProgressCallback? onProgress,
    CancelToken? cancelToken,
  }) async {
    final formData = await CandidateUploadFormData.forIntroVideo(
      videoFile: videoFile,
      durationSeconds: durationSeconds,
    );

    final response = await _dioClient.dio.post<dynamic>(
      ApiEndpoints.candidateVideo,
      data: formData,
      cancelToken: cancelToken,
      options: Options(
        sendTimeout: const Duration(minutes: 10),
        receiveTimeout: const Duration(minutes: 10),
      ),
      onSendProgress: onProgress == null
          ? null
          : (sent, total) {
              if (total > 0) {
                onProgress((sent / total).clamp(0.0, 1.0));
              }
            },
    );

    if (response.data is Map<String, dynamic>) {
      final map = response.data as Map<String, dynamic>;
      final videoData = map['data'] is Map<String, dynamic>
          ? map['data'] as Map<String, dynamic>
          : map;
      return CandidateDocumentModel.fromJson(videoData);
    }
    throw const FormatException('Invalid video upload payload');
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
  Future<PaginatedCompaniesModel> fetchCompanies({
    int page = 1,
    int perPage = 10,
    CancelToken? cancelToken,
  }) async {
    final response = await _dioClient.dio.get<dynamic>(
      ApiEndpoints.companies,
      queryParameters: {'page': page, 'per_page': perPage},
      cancelToken: cancelToken,
    );
    return PaginatedCompaniesModel.fromApiResponse(
      response.data,
      requestedPage: page,
      requestedPerPage: perPage,
    );
  }

  @override
  Future<CompanyListingModel> fetchCompanyDetail(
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
    throw const FormatException('Invalid company detail payload');
  }
}
