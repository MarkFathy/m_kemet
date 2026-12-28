import 'package:get_it/get_it.dart';
import 'package:m_kemet/core/services/cache_service.dart';
import 'package:m_kemet/core/services/notification_service.dart';
import 'package:m_kemet/features/job_seeker/data/datasources/job_seeker_remote_data_source.dart';
import 'package:m_kemet/features/job_seeker/data/repositories/job_seeker_repository_impl.dart';
import 'package:m_kemet/features/job_seeker/data/services/candidate_media_service.dart';
import 'package:m_kemet/features/job_seeker/data/services/media_compression_service.dart';
import 'package:m_kemet/features/job_seeker/domain/entities/companies/company_listing_entity.dart';
import 'package:m_kemet/features/job_seeker/domain/entities/contact_requests/request_approval_status.dart';
import 'package:m_kemet/features/job_seeker/domain/repositories/job_seeker_repository.dart';
import 'package:m_kemet/features/job_seeker/domain/usecases/companies/apply_to_company_usecase.dart';
import 'package:m_kemet/features/job_seeker/domain/usecases/companies/get_companies_usecase.dart';
import 'package:m_kemet/features/job_seeker/domain/usecases/companies/get_company_detail_usecase.dart';
import 'package:m_kemet/features/job_seeker/domain/usecases/contact_requests/get_my_contact_requests_usecase.dart';
import 'package:m_kemet/features/job_seeker/domain/usecases/lookups/get_job_seeker_lookups_usecase.dart';
import 'package:m_kemet/features/job_seeker/domain/usecases/profile/get_candidate_profile_usecase.dart';
import 'package:m_kemet/features/job_seeker/domain/usecases/profile/update_candidate_profile_usecase.dart';
import 'package:m_kemet/features/job_seeker/domain/usecases/profile/upload_candidate_document_usecase.dart';
import 'package:m_kemet/features/job_seeker/domain/usecases/profile/upload_candidate_video_usecase.dart';
import 'package:m_kemet/features/job_seeker/presentation/companies/bloc/companies_bloc.dart';
import 'package:m_kemet/features/job_seeker/presentation/company_detail/bloc/company_detail_bloc.dart';
import 'package:m_kemet/features/job_seeker/presentation/contact_requests/bloc/my_contact_requests_bloc.dart';
import 'package:m_kemet/features/job_seeker/presentation/main/bloc/job_seeker_main_bloc.dart';
import 'package:m_kemet/features/job_seeker/presentation/profile/bloc/job_seeker_profile_bloc.dart';
import 'package:m_kemet/features/job_seeker/presentation/profile/bloc/job_seeker_profile_event.dart';
import 'package:m_kemet/features/job_seeker/presentation/request_status/bloc/request_status_bloc.dart';

JobSeekerProfileBloc? _activeJobSeekerProfileBloc;

/// Resets the shared [JobSeekerProfileBloc] only if it was already instantiated.
///
/// Never calls `sl<JobSeekerProfileBloc>()`, so logging out from a company
/// session or before visiting job-seeker screens will not lazily create it.
void resetJobSeekerProfileSessionIfActive() {
  final bloc = _activeJobSeekerProfileBloc;
  if (bloc == null) return;
  if (bloc.isClosed) {
    _activeJobSeekerProfileBloc = null;
    return;
  }
  bloc.add(const JobSeekerProfileEvent.sessionReset());
}

void registerJobSeekerDependencies(GetIt sl) {
  sl
    // ─── Job Seeker Profile Feature ────────────────────────────────────────
    ..registerLazySingleton<JobSeekerRemoteDataSource>(
      () => JobSeekerRemoteDataSourceImpl(sl()),
    )
    ..registerLazySingleton(() => const MediaCompressionService())
    ..registerLazySingleton<CandidateMediaService>(
      CandidateMediaServiceImpl.new,
    )
    ..registerLazySingleton<JobSeekerRepository>(
      () => JobSeekerRepositoryImpl(
        remoteDataSource: sl(),
        mediaCompressionService: sl(),
        currentLanguage: () =>
            (CacheStorage.read('app_language') as String?) ?? 'ar',
      ),
    )
    ..registerLazySingleton(() => GetJobSeekerLookupsUseCase(sl()))
    ..registerLazySingleton(() => GetCandidateProfileUseCase(sl()))
    ..registerLazySingleton(() => UpdateCandidateProfileUseCase(sl()))
    ..registerLazySingleton(() => UploadCandidateDocumentUseCase(sl()))
    ..registerLazySingleton(() => UploadCandidateVideoUseCase(sl()))
    ..registerLazySingleton(() => GetMyContactRequestsUseCase(sl()))
    ..registerLazySingleton(() => GetCompaniesUseCase(sl()))
    ..registerLazySingleton(() => GetCompanyDetailUseCase(sl()))
    ..registerLazySingleton(() => ApplyToCompanyUseCase(sl()))
    ..registerFactoryParam<JobSeekerMainBloc, int, void>(
      (initialIndex, _) => JobSeekerMainBloc(initialIndex: initialIndex),
    )
    ..registerFactory(
      () => MyContactRequestsBloc(
        getMyContactRequestsUseCase: sl(),
        internetConnectionService: sl(),
      ),
    )
    ..registerFactoryParam<RequestStatusBloc, RequestApprovalStatus, void>(
      (initialStatus, _) => RequestStatusBloc(
        getCandidateProfileUseCase: sl(),
        internetConnectionService: sl(),
        initialStatus: initialStatus,
      ),
    )
    ..registerFactory(
      () => CompaniesBloc(
        getCompaniesUseCase: sl(),
        internetConnectionService: sl(),
      ),
    )
    ..registerFactoryParam<CompanyDetailBloc, int, CompanyListingEntity?>(
      (companyId, initialCompany) => CompanyDetailBloc(
        getCompanyDetailUseCase: sl(),
        getCandidateProfileUseCase: sl(),
        applyToCompanyUseCase: sl(),
        internetConnectionService: sl(),
        companyId: companyId,
        initialCompany: initialCompany,
      ),
    )
    ..registerLazySingleton<JobSeekerProfileBloc>(
      () {
        final bloc = JobSeekerProfileBloc(
          getJobSeekerLookupsUseCase: sl(),
          getCandidateProfileUseCase: sl(),
          updateCandidateProfileUseCase: sl(),
          uploadCandidateDocumentUseCase: sl(),
          uploadCandidateVideoUseCase: sl(),
          internetConnectionService: sl(),
          notificationTrigger: NotificationService.notificationTriggerNotifier,
        );
        _activeJobSeekerProfileBloc = bloc;
        return bloc;
      },
      dispose: (bloc) {
        if (identical(_activeJobSeekerProfileBloc, bloc)) {
          _activeJobSeekerProfileBloc = null;
        }
        return bloc.close();
      },
    );
}
