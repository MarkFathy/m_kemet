import 'dart:io';

import 'package:dio/dio.dart';
import 'package:fpdart/fpdart.dart';
import 'package:m_kemet/core/error/exceptions.dart';
import 'package:m_kemet/core/network/api_call_helper.dart';
import 'package:m_kemet/core/network/request_cancellation.dart';
import 'package:m_kemet/features/job_seeker/data/datasources/job_seeker_remote_data_source.dart';
import 'package:m_kemet/features/job_seeker/data/models/profile/candidate_profile_update_request_model.dart';
import 'package:m_kemet/features/job_seeker/data/services/media_compression_service.dart';
import 'package:m_kemet/features/job_seeker/domain/entities/companies/company_listing_entity.dart';
import 'package:m_kemet/features/job_seeker/domain/entities/companies/paginated_companies_entity.dart';
import 'package:m_kemet/features/job_seeker/domain/entities/contact_requests/contact_request_entity.dart';
import 'package:m_kemet/features/job_seeker/domain/entities/lookups/experience_level_entity.dart';
import 'package:m_kemet/features/job_seeker/domain/entities/lookups/job_seeker_lookups_entity.dart';
import 'package:m_kemet/features/job_seeker/domain/entities/lookups/qualification_entity.dart';
import 'package:m_kemet/features/job_seeker/domain/entities/profile/candidate_document_entity.dart';
import 'package:m_kemet/features/job_seeker/domain/entities/profile/candidate_profile_detail_entity.dart';
import 'package:m_kemet/features/job_seeker/domain/entities/profile/update_candidate_profile_params.dart';
import 'package:m_kemet/features/job_seeker/domain/entities/shared/job_seeker_failure.dart';
import 'package:m_kemet/features/job_seeker/domain/repositories/job_seeker_repository.dart';
import 'package:m_kemet/features/job_seeker/domain/usecases/shared/job_seeker_usecase.dart';
import 'package:m_kemet/shared/domain/entities/country_entity.dart';
import 'package:m_kemet/shared/domain/entities/profession_entity.dart';

final class JobSeekerRepositoryImpl implements JobSeekerRepository {
  final JobSeekerRemoteDataSource remoteDataSource;
  final MediaCompressionService mediaCompressionService;
  final String Function() currentLanguage;

  JobSeekerLookupsEntity? _cachedLookups;
  String? _cachedLanguage;
  int _lookupCacheGeneration = 0;

  static const int _maxImageUploadMb = 25;
  static const int _maxVideoUploadMb = 100;
  static const int _maxImageUploadBytes = _maxImageUploadMb * 1024 * 1024;
  static const int _maxVideoUploadBytes = _maxVideoUploadMb * 1024 * 1024;

  JobSeekerRepositoryImpl({
    required this.remoteDataSource,
    required this.mediaCompressionService,
    String Function()? currentLanguage,
  }) : currentLanguage = currentLanguage ?? _defaultLanguage;

  static String _defaultLanguage() => 'ar';

  @override
  Future<Either<JobSeekerFailure, List<ProfessionEntity>>> getProfessions() =>
      _runCall(remoteDataSource.fetchProfessions);

  @override
  Future<Either<JobSeekerFailure, List<ExperienceLevelEntity>>>
  getExperienceLevels() => _runCall(
    () async =>
        (await remoteDataSource.fetchExperienceLevels())
            .map((m) => m.toEntity())
            .toList(),
  );

  @override
  Future<Either<JobSeekerFailure, List<QualificationEntity>>>
  getQualifications() => _runCall(
    () async =>
        (await remoteDataSource.fetchQualifications())
            .map((m) => m.toEntity())
            .toList(),
  );

  @override
  Future<Either<JobSeekerFailure, List<CountryEntity>>> getCountries() =>
      _runCall(remoteDataSource.fetchCountries);

  @override
  void invalidateLookupsCache() {
    _lookupCacheGeneration++;
    _cachedLookups = null;
    _cachedLanguage = null;
  }

  @override
  Future<Either<JobSeekerFailure, JobSeekerLookupsEntity>> getLookups() async {
    // Capture language & cache generation at fetch start so a mid-fetch locale
    // switch cannot populate cache under the wrong language.
    final requestLang = currentLanguage();
    final requestGen = _lookupCacheGeneration;
    final cached = _cachedLookups;
    if (cached != null && _cachedLanguage == requestLang) {
      return Right(cached);
    }

    final (
      professionsRes,
      expLevelsRes,
      qualificationsRes,
      countriesRes,
    ) = await (
      getProfessions(),
      getExperienceLevels(),
      getQualifications(),
      getCountries(),
    ).wait;

    final combined = Either<JobSeekerFailure, JobSeekerLookupsEntity>.Do((
      $,
    ) {
      final professions = $(professionsRes);
      final experienceLevels = $(expLevelsRes);
      final qualifications = $(qualificationsRes);
      final countries = $(countriesRes);
      return JobSeekerLookupsEntity(
        professions: professions,
        experienceLevels: experienceLevels,
        qualifications: qualifications,
        countries: countries,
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

  @override
  Future<Either<JobSeekerFailure, CandidateProfileDetailEntity>>
  getCandidateProfile({RequestCancellation? cancellation}) => _withCancelToken(
    cancellation,
    (token) => _runCall(
      () async =>
          (await remoteDataSource.fetchCandidateProfile(cancelToken: token))
              .toEntity(),
    ),
  );

  @override
  Future<Either<JobSeekerFailure, CandidateProfileDetailEntity>>
  updateCandidateProfile(UpdateCandidateProfileParams params) => _runCall(
    () async =>
        (await remoteDataSource.updateCandidateProfile(
          CandidateProfileUpdateRequestModel.fromParams(params),
        )).toEntity(),
  );

  @override
  Future<Either<JobSeekerFailure, CandidateDocumentEntity>> uploadDocument({
    required String documentType,
    required String filePath,
    UploadProgressCallback? onProgress,
    RequestCancellation? cancellation,
  }) async {
    final file = File(filePath);
    final int fileLength;
    try {
      fileLength = await file.length();
    } on Object catch (_) {
      return const Left(JobSeekerFailure.fileReadFailed());
    }
    if (fileLength > _maxImageUploadBytes) {
      return const Left(
        JobSeekerFailure.fileTooLarge(maxMb: _maxImageUploadMb),
      );
    }

    final uploadFile = await mediaCompressionService.compressImageForUpload(
      file,
    );
    try {
      return await _withCancelToken(
        cancellation,
        (token) => _runCall(
          () async =>
              (await remoteDataSource.uploadDocument(
                documentType: documentType,
                file: uploadFile,
                onProgress: onProgress,
                cancelToken: token,
              )).toEntity(),
          formatFailure: const JobSeekerFailure.uploadFailed(),
        ),
      );
    } finally {
      await _deleteTempFile(uploadFile, original: file);
    }
  }

  @override
  Future<Either<JobSeekerFailure, CandidateDocumentEntity>> uploadIntroVideo({
    required String filePath,
    int? durationSeconds,
    UploadProgressCallback? onProgress,
    RequestCancellation? cancellation,
  }) async {
    final videoFile = File(filePath);
    final int videoLength;
    try {
      videoLength = await videoFile.length();
    } on Object catch (_) {
      return const Left(JobSeekerFailure.fileReadFailed());
    }
    if (videoLength > _maxVideoUploadBytes) {
      return const Left(
        JobSeekerFailure.videoTooLarge(maxMb: _maxVideoUploadMb),
      );
    }

    final compressed = await mediaCompressionService.compressVideoForUpload(
      videoFile,
    );
    final uploadFile = compressed ?? videoFile;
    try {
      return await _withCancelToken(
        cancellation,
        (token) => _runCall(
          () async =>
              (await remoteDataSource.uploadIntroVideo(
                videoFile: uploadFile,
                durationSeconds: durationSeconds,
                onProgress: onProgress,
                cancelToken: token,
              )).toEntity(),
          formatFailure: const JobSeekerFailure.videoUploadFailed(),
        ),
      );
    } finally {
      await _deleteTempFile(uploadFile, original: videoFile);
    }
  }

  @override
  Future<Either<JobSeekerFailure, List<ContactRequestEntity>>>
  getMyContactRequests() => _runCall(
    () async =>
        (await remoteDataSource.fetchMyContactRequests())
            .map((m) => m.toEntity())
            .toList(),
  );

  @override
  Future<Either<JobSeekerFailure, PaginatedCompaniesEntity>> getCompanies({
    int page = 1,
    int perPage = 10,
    RequestCancellation? cancellation,
  }) => _withCancelToken(
    cancellation,
    (token) => _runCall(
      () async =>
          (await remoteDataSource.fetchCompanies(
            page: page,
            perPage: perPage,
            cancelToken: token,
          )).toEntity(),
    ),
  );

  @override
  Future<Either<JobSeekerFailure, CompanyListingEntity>> getCompanyDetail(
    int id, {
    RequestCancellation? cancellation,
  }) => _withCancelToken(
    cancellation,
    (token) => _runCall(
      () async =>
          (await remoteDataSource.fetchCompanyDetail(id, cancelToken: token))
              .toEntity(),
    ),
  );

  @override
  Future<Either<JobSeekerFailure, void>> applyToCompany(
    int companyId, {
    String? notes,
  }) => _runCall(() => remoteDataSource.applyToCompany(companyId, notes: notes));

  Future<Either<JobSeekerFailure, T>> _runCall<T>(
    Future<T> Function() call, {
    JobSeekerFailure formatFailure = const JobSeekerFailure.invalidResponse(),
  }) async {
    try {
      return Right(await call());
    } on ServerException catch (e) {
      return Left(_mapServerException(e));
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) {
        return const Left(JobSeekerFailure.cancelled());
      }
      if (e.type == DioExceptionType.connectionTimeout ||
          e.type == DioExceptionType.receiveTimeout ||
          e.type == DioExceptionType.sendTimeout ||
          e.type == DioExceptionType.connectionError) {
        return const Left(JobSeekerFailure.network());
      }
      final failure = mapDioExceptionToFailure(e);
      return Left(_mapServerException(failure.serverException));
    } on FormatException catch (_) {
      return Left(formatFailure);
    } on Object catch (e) {
      return Left(JobSeekerFailure.server(backendMessage: e.toString()));
    }
  }

  static JobSeekerFailure _mapServerException(ServerException e) {
    if (e is CancelledException) return const JobSeekerFailure.cancelled();
    if (e is NetworkException) return const JobSeekerFailure.network();
    if (e is NotFoundException || e.statusCode == 404) {
      return const JobSeekerFailure.notFound();
    }
    if (e is ConflictException || e.statusCode == 409) {
      return JobSeekerFailure.conflict(backendMessage: e.message);
    }
    return JobSeekerFailure.server(
      statusCode: e.statusCode,
      backendMessage: e.message.trim().isNotEmpty ? e.message : null,
    );
  }

  Future<Either<JobSeekerFailure, T>> _withCancelToken<T>(
    RequestCancellation? cancellation,
    Future<Either<JobSeekerFailure, T>> Function(CancelToken? token) action,
  ) async {
    if (cancellation == null) return action(null);
    if (cancellation.isCancelled) {
      return const Left(JobSeekerFailure.cancelled());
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

  static Future<void> _deleteTempFile(
    File file, {
    required File original,
  }) async {
    if (file.path == original.path) return;
    try {
      if (file.existsSync()) {
        await file.delete();
      }
    } on Object catch (_) {}
  }
}
