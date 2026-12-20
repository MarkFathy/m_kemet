import 'dart:io';

import 'package:dio/dio.dart';
import 'package:fpdart/fpdart.dart';
import 'package:m_kemet/src/core/error/exceptions.dart';
import 'package:m_kemet/src/core/error/failure.dart';
import 'package:m_kemet/src/core/network/api_call_helper.dart';
import 'package:m_kemet/src/core/services/media_compression_service.dart';
import 'package:m_kemet/src/features/auth/domain/entities/country_entity.dart';
import 'package:m_kemet/src/features/auth/domain/entities/gender_entity.dart';
import 'package:m_kemet/src/features/job_seeker/data/datasources/job_seeker_remote_data_source.dart';
import 'package:m_kemet/src/features/job_seeker/data/models/candidate_profile_update_request.dart';
import 'package:m_kemet/src/features/job_seeker/data/models/contact_request_model.dart';
import 'package:m_kemet/src/features/job_seeker/domain/entities/candidate_document_entity.dart';
import 'package:m_kemet/src/features/job_seeker/domain/entities/candidate_profile_detail_entity.dart';
import 'package:m_kemet/src/features/job_seeker/domain/entities/company_listing_entity.dart';
import 'package:m_kemet/src/features/job_seeker/domain/entities/experience_level_entity.dart';
import 'package:m_kemet/src/features/job_seeker/domain/entities/paginated_companies_entity.dart';
import 'package:m_kemet/src/features/job_seeker/domain/entities/profession_entity.dart';
import 'package:m_kemet/src/features/job_seeker/domain/entities/qualification_entity.dart';
import 'package:m_kemet/src/features/job_seeker/domain/repositories/job_seeker_repository.dart';

class JobSeekerRepositoryImpl implements JobSeekerRepository {
  final JobSeekerRemoteDataSource remoteDataSource;
  final MediaCompressionService mediaCompressionService;

  JobSeekerRepositoryImpl({
    required this.remoteDataSource,
    required this.mediaCompressionService,
  });

  @override
  Future<Either<Failure, List<ProfessionEntity>>> getProfessions() =>
      safeApiCall(remoteDataSource.fetchProfessions);

  @override
  Future<Either<Failure, List<ExperienceLevelEntity>>> getExperienceLevels() =>
      safeApiCall(remoteDataSource.fetchExperienceLevels);

  @override
  Future<Either<Failure, List<QualificationEntity>>> getQualifications() =>
      safeApiCall(remoteDataSource.fetchQualifications);

  @override
  Future<Either<Failure, List<CountryEntity>>> getCountries() =>
      safeApiCall(remoteDataSource.fetchCountries);

  @override
  Future<Either<Failure, List<GenderEntity>>> getGenders() =>
      safeApiCall(remoteDataSource.fetchGenders);

  @override
  Future<Either<Failure, CandidateProfileDetailEntity>> getCandidateProfile({
    CancelToken? cancelToken,
  }) => safeApiCall(
    () => remoteDataSource.fetchCandidateProfile(cancelToken: cancelToken),
  );

  @override
  Future<Either<Failure, CandidateProfileDetailEntity>> updateCandidateProfile(
    CandidateProfileUpdateRequest request,
  ) => safeApiCall(() => remoteDataSource.updateCandidateProfile(request));

  static const int _maxImageUploadBytes = 25 * 1024 * 1024;
  static const int _maxVideoUploadBytes = 100 * 1024 * 1024;

  @override
  Future<Either<Failure, CandidateDocumentEntity>> uploadDocument({
    required String documentType,
    required File file,
    void Function(int sent, int total)? onSendProgress,
  }) async {
    final int fileLength;
    try {
      fileLength = await file.length();
    } on Object catch (e) {
      return Left(ServerFailure(ServerException(400, e.toString(), null)));
    }
    if (fileLength > _maxImageUploadBytes) {
      return const Left(
        ServerFailure(ServerException(400, 'File is larger than 25 MB', null)),
      );
    }
    final uploadFile = await mediaCompressionService.compressImageForUpload(
      file,
    );
    try {
      return await safeApiCall(
        () => remoteDataSource.uploadDocument(
          documentType: documentType,
          file: uploadFile,
          onSendProgress: onSendProgress,
        ),
      );
    } finally {
      await _deleteTempFile(uploadFile, original: file);
    }
  }

  @override
  Future<Either<Failure, CandidateDocumentEntity>> uploadIntroVideo({
    required File videoFile,
    int? durationSeconds,
    void Function(int sent, int total)? onSendProgress,
  }) async {
    final int videoLength;
    try {
      videoLength = await videoFile.length();
    } on Object catch (e) {
      return Left(ServerFailure(ServerException(400, e.toString(), null)));
    }
    if (videoLength > _maxVideoUploadBytes) {
      return const Left(
        ServerFailure(
          ServerException(400, 'Video is larger than 100 MB', null),
        ),
      );
    }
    final compressed = await mediaCompressionService.compressVideoForUpload(
      videoFile,
    );
    final uploadFile = compressed ?? videoFile;
    try {
      return await safeApiCall(
        () => remoteDataSource.uploadIntroVideo(
          videoFile: uploadFile,
          durationSeconds: durationSeconds,
          onSendProgress: onSendProgress,
        ),
      );
    } finally {
      await _deleteTempFile(uploadFile, original: videoFile);
    }
  }

  static Future<void> _deleteTempFile(
    File file, {
    required File original,
  }) async {
    if (file.path == original.path) return;
    try {
      if (!file.existsSync()) return;
      await file.delete();
    } on Object catch (_) {}
  }

  @override
  Future<Either<Failure, List<ContactRequestModel>>> getMyContactRequests() =>
      safeApiCall(remoteDataSource.fetchMyContactRequests);

  @override
  Future<Either<Failure, PaginatedCompaniesEntity>> getCompanies({
    int page = 1,
    int perPage = 10,
    CancelToken? cancelToken,
  }) => safeApiCall(
    () => remoteDataSource.fetchCompanies(
      page: page,
      perPage: perPage,
      cancelToken: cancelToken,
    ),
  );

  @override
  Future<Either<Failure, CompanyListingEntity>> getCompanyDetail(
    int id, {
    CancelToken? cancelToken,
  }) => safeApiCall(
    () => remoteDataSource.fetchCompanyDetail(id, cancelToken: cancelToken),
  );

  @override
  Future<Either<Failure, void>> applyToCompany(
    int companyId, {
    String? notes,
  }) => safeApiCall(
    () => remoteDataSource.applyToCompany(companyId, notes: notes),
  );
}
