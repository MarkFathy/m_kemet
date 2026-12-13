import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get_it/get_it.dart';
import 'package:m_kemet/src/core/app_cubit/app_bloc.dart';
import 'package:m_kemet/src/core/helpers/cache_service.dart';
import 'package:m_kemet/src/core/network/dio_client.dart';
import 'package:m_kemet/src/core/network/stability_interceptor.dart';
import 'package:m_kemet/src/core/services/internet_connection_service.dart';
import 'package:m_kemet/src/core/services/media_compression_service.dart';
import 'package:m_kemet/src/core/services/notification_service.dart';
import 'package:m_kemet/src/core/services/session_manager.dart';
import 'package:m_kemet/src/features/auth/data/datasources/auth_local_data_source.dart';
import 'package:m_kemet/src/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:m_kemet/src/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:m_kemet/src/features/auth/domain/repositories/auth_repository.dart';
import 'package:m_kemet/src/features/auth/domain/usecases/delete_account_usecase.dart';
import 'package:m_kemet/src/features/auth/domain/usecases/forgot_password_usecase.dart';
import 'package:m_kemet/src/features/auth/domain/usecases/get_countries_usecase.dart';
import 'package:m_kemet/src/features/auth/domain/usecases/get_genders_usecase.dart';
import 'package:m_kemet/src/features/auth/domain/usecases/get_profile_usecase.dart';
import 'package:m_kemet/src/features/auth/domain/usecases/get_terms_usecase.dart';
import 'package:m_kemet/src/features/auth/domain/usecases/login_usecase.dart';
import 'package:m_kemet/src/features/auth/domain/usecases/logout_usecase.dart';
import 'package:m_kemet/src/features/auth/domain/usecases/register_candidate_usecase.dart';
import 'package:m_kemet/src/features/auth/domain/usecases/register_company_usecase.dart';
import 'package:m_kemet/src/features/auth/domain/usecases/resend_otp_usecase.dart';
import 'package:m_kemet/src/features/auth/domain/usecases/reset_password_usecase.dart';
import 'package:m_kemet/src/features/auth/domain/usecases/verify_otp_usecase.dart';
import 'package:m_kemet/src/features/auth/domain/usecases/verify_reset_otp_usecase.dart';
import 'package:m_kemet/src/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:m_kemet/src/features/bookmarks/data/datasources/bookmarks_local_data_source.dart';
import 'package:m_kemet/src/features/bookmarks/data/datasources/bookmarks_remote_data_source.dart';
import 'package:m_kemet/src/features/bookmarks/data/repositories/bookmarks_repository_impl.dart';
import 'package:m_kemet/src/features/bookmarks/domain/repositories/bookmarks_repository.dart';
import 'package:m_kemet/src/features/bookmarks/domain/usecases/get_bookmarks_usecase.dart';
import 'package:m_kemet/src/features/bookmarks/domain/usecases/toggle_bookmark_usecase.dart';
import 'package:m_kemet/src/features/bookmarks/presentation/bloc/bookmarks_bloc.dart';
import 'package:m_kemet/src/features/candidate_search/data/datasources/candidate_search_remote_data_source.dart';
import 'package:m_kemet/src/features/candidate_search/data/repositories/candidate_search_repository_impl.dart';
import 'package:m_kemet/src/features/candidate_search/domain/repositories/candidate_search_repository.dart';
import 'package:m_kemet/src/features/candidate_search/domain/usecases/filter_candidates_usecase.dart';
import 'package:m_kemet/src/features/candidate_search/domain/usecases/get_initial_candidates_usecase.dart';
import 'package:m_kemet/src/features/candidate_search/domain/usecases/get_popular_professions_usecase.dart';
import 'package:m_kemet/src/features/candidate_search/domain/usecases/get_top_countries_usecase.dart';
import 'package:m_kemet/src/features/candidate_search/domain/usecases/search_candidates_usecase.dart';
import 'package:m_kemet/src/features/candidate_search/presentation/bloc/candidate_search_bloc.dart';
import 'package:m_kemet/src/features/company/data/datasources/candidate_local_data_source.dart';
import 'package:m_kemet/src/features/company/data/datasources/candidate_remote_data_source.dart';
import 'package:m_kemet/src/features/company/data/repositories/candidate_repository_impl.dart';
import 'package:m_kemet/src/features/company/domain/entities/candidate_entity.dart';
import 'package:m_kemet/src/features/company/domain/repositories/candidate_repository.dart';
import 'package:m_kemet/src/features/company/domain/usecases/get_candidate_detail_usecase.dart';
import 'package:m_kemet/src/features/company/domain/usecases/get_company_contact_requests_usecase.dart';
import 'package:m_kemet/src/features/company/domain/usecases/send_contact_request_usecase.dart';
import 'package:m_kemet/src/features/company/presentation/bloc/candidate_detail_bloc.dart';
import 'package:m_kemet/src/features/company/presentation/bloc/company_requests_bloc.dart';
import 'package:m_kemet/src/features/job_seeker/data/datasources/job_seeker_remote_data_source.dart';
import 'package:m_kemet/src/features/job_seeker/data/repositories/job_seeker_repository_impl.dart';
import 'package:m_kemet/src/features/job_seeker/domain/entities/company_listing_entity.dart';
import 'package:m_kemet/src/features/job_seeker/domain/repositories/job_seeker_repository.dart';
import 'package:m_kemet/src/features/job_seeker/domain/usecases/apply_to_company_usecase.dart';
import 'package:m_kemet/src/features/job_seeker/domain/usecases/get_candidate_profile_usecase.dart';
import 'package:m_kemet/src/features/job_seeker/domain/usecases/get_companies_usecase.dart';
import 'package:m_kemet/src/features/job_seeker/domain/usecases/get_company_detail_usecase.dart';
import 'package:m_kemet/src/features/job_seeker/domain/usecases/get_job_seeker_lookups_usecase.dart';
import 'package:m_kemet/src/features/job_seeker/domain/usecases/get_my_contact_requests_usecase.dart';
import 'package:m_kemet/src/features/job_seeker/domain/usecases/update_candidate_profile_usecase.dart';
import 'package:m_kemet/src/features/job_seeker/domain/usecases/upload_candidate_document_usecase.dart';
import 'package:m_kemet/src/features/job_seeker/domain/usecases/upload_candidate_video_usecase.dart';
import 'package:m_kemet/src/features/job_seeker/presentation/bloc/companies_bloc.dart';
import 'package:m_kemet/src/features/job_seeker/presentation/bloc/company_detail_bloc.dart';
import 'package:m_kemet/src/features/job_seeker/presentation/bloc/job_seeker_profile_bloc.dart';
import 'package:m_kemet/src/features/notifications/data/datasources/notifications_remote_data_source.dart';
import 'package:m_kemet/src/features/notifications/data/repositories/notifications_repository_impl.dart';
import 'package:m_kemet/src/features/notifications/domain/repositories/notifications_repository.dart';
import 'package:m_kemet/src/features/notifications/domain/usecases/delete_all_notifications_usecase.dart';
import 'package:m_kemet/src/features/notifications/domain/usecases/delete_notification_usecase.dart';
import 'package:m_kemet/src/features/notifications/domain/usecases/get_notification_status_usecase.dart';
import 'package:m_kemet/src/features/notifications/domain/usecases/get_notifications_usecase.dart';
import 'package:m_kemet/src/features/notifications/domain/usecases/mark_all_notifications_as_read_usecase.dart';
import 'package:m_kemet/src/features/notifications/domain/usecases/mark_notification_as_read_usecase.dart';
import 'package:m_kemet/src/features/notifications/domain/usecases/set_notification_status_usecase.dart';
import 'package:m_kemet/src/features/notifications/presentation/bloc/notifications_bloc.dart';
import 'package:m_kemet/src/features/onboarding/data/datasources/onboarding_local_data_source.dart';
import 'package:m_kemet/src/features/onboarding/data/repositories/onboarding_repository_impl.dart';
import 'package:m_kemet/src/features/onboarding/domain/repositories/onboarding_repository.dart';
import 'package:m_kemet/src/features/onboarding/domain/usecases/complete_onboarding_usecase.dart';
import 'package:m_kemet/src/features/onboarding/domain/usecases/get_onboarding_data_usecase.dart';
import 'package:m_kemet/src/features/onboarding/presentation/bloc/onboarding_bloc.dart';
import 'package:m_kemet/src/features/user_type_selection/data/datasources/user_type_local_data_source.dart';
import 'package:m_kemet/src/features/user_type_selection/data/repositories/user_type_repository_impl.dart';
import 'package:m_kemet/src/features/user_type_selection/domain/repositories/user_type_repository.dart';
import 'package:m_kemet/src/features/user_type_selection/domain/usecases/save_user_type_usecase.dart';
import 'package:m_kemet/src/features/user_type_selection/presentation/bloc/user_type_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

final sl = GetIt.instance;

IInternetConnectionService _internetConnectionService() =>
    sl<InternetConnectionService>();

Future<void> init() async => setupServiceLocator();

Future<void> setupServiceLocator() async {
  // ─── External Storage ────────────────────────────────────────────────────
  final sharedPrefs = await SharedPreferences.getInstance();
  await CacheStorage.init(sharedPrefs);
  try {
    await SessionManager.primeAccessTokenCache();
  } on Object catch (_) {
    // A corrupt secure-storage entry must not block startup.
  }
  sl.registerLazySingleton<SharedPreferences>(() => sharedPrefs);
  sl.registerLazySingleton(() => const FlutterSecureStorage());

  // ─── Network ─────────────────────────────────────────────────────────────
  // DioClient is a singleton that holds the configured Dio instance with:
  //   • StabilityInterceptor — reachability & latency signals
  //   • AuthInterceptor      — attaches Bearer token from SecureStorage
  //   • ErrorInterceptor     — maps HTTP errors → typed ServerException
  //   • PrettyDioLogger      — request/response logging (debug builds only)
  sl
    ..registerLazySingleton<InternetConnectionService>(
      InternetConnectionService.new,
    )
    ..registerLazySingleton<IInternetConnectionService>(
      _internetConnectionService,
    )
    ..registerLazySingleton<StabilityInterceptor>(
      () => StabilityInterceptor(sl<IInternetConnectionService>()),
    )
    ..registerLazySingleton<DioClient>(
      () => DioClient(stabilityInterceptor: sl<StabilityInterceptor>()),
    );

  // ─── App Bloc ───────────────────────────────────────────────────────────
  sl
    ..registerLazySingleton(AppBloc.new)
    // ─── Services ──────────────────────────────────────────────────────────
    ..registerLazySingleton(NotificationService.new)
    ..registerLazySingleton(() => const MediaCompressionService())
    // ─── Onboarding Feature ────────────────────────────────────────────────
    ..registerLazySingleton<OnboardingLocalDataSource>(
      () => OnboardingLocalDataSourceImpl(sl()),
    )
    ..registerLazySingleton<OnboardingRepository>(
      () => OnboardingRepositoryImpl(sl()),
    )
    ..registerLazySingleton(() => GetOnboardingDataUseCase(sl()))
    ..registerLazySingleton(() => CompleteOnboardingUseCase(sl()))
    ..registerFactory(
      () => OnboardingBloc(
        getOnboardingDataUseCase: sl(),
        completeOnboardingUseCase: sl(),
      ),
    )
    // ─── User Type Selection Feature ───────────────────────────────────────
    ..registerLazySingleton<UserTypeLocalDataSource>(
      () => UserTypeLocalDataSourceImpl(sl()),
    )
    ..registerLazySingleton<UserTypeRepository>(
      () => UserTypeRepositoryImpl(sl()),
    )
    ..registerLazySingleton(() => SaveUserTypeUseCase(sl()))
    ..registerFactory(() => UserTypeBloc(saveUserTypeUseCase: sl()))
    // ─── Auth Feature ──────────────────────────────────────────────────────
    ..registerLazySingleton<AuthLocalDataSource>(AuthLocalDataSourceImpl.new)
    ..registerLazySingleton<AuthRemoteDataSource>(
      () => AuthRemoteDataSourceImpl(sl()),
    )
    ..registerLazySingleton<AuthRepository>(
      () => AuthRepositoryImpl(remoteDataSource: sl(), localDataSource: sl()),
    )
    ..registerLazySingleton(() => RegisterCandidateUseCase(sl()))
    ..registerLazySingleton(() => RegisterCompanyUseCase(sl()))
    ..registerLazySingleton(() => LoginUseCase(sl()))
    ..registerLazySingleton(() => VerifyOtpUseCase(sl()))
    ..registerLazySingleton(() => ResendOtpUseCase(sl()))
    ..registerLazySingleton(() => ForgotPasswordUseCase(sl()))
    ..registerLazySingleton(() => VerifyResetOtpUseCase(sl()))
    ..registerLazySingleton(() => ResetPasswordUseCase(sl()))
    ..registerLazySingleton(() => GetProfileUseCase(sl()))
    ..registerLazySingleton(() => LogoutUseCase(sl()))
    ..registerLazySingleton(() => DeleteAccountUseCase(sl()))
    ..registerLazySingleton(() => GetGendersUseCase(sl()))
    ..registerLazySingleton(() => GetCountriesUseCase(sl()))
    ..registerLazySingleton(() => GetTermsUseCase(sl()))
    ..registerFactory(
      () => AuthBloc(
        registerCandidateUseCase: sl(),
        registerCompanyUseCase: sl(),
        loginUseCase: sl(),
        verifyOtpUseCase: sl(),
        resendOtpUseCase: sl(),
        forgotPasswordUseCase: sl(),
        verifyResetOtpUseCase: sl(),
        resetPasswordUseCase: sl(),
        getProfileUseCase: sl(),
        logoutUseCase: sl(),
        deleteAccountUseCase: sl(),
        getGendersUseCase: sl(),
        getCountriesUseCase: sl(),
        getTermsUseCase: sl(),
      ),
    )
    // ─── Job Seeker Profile Feature ────────────────────────────────────────
    ..registerLazySingleton<JobSeekerRemoteDataSource>(
      () => JobSeekerRemoteDataSourceImpl(sl()),
    )
    ..registerLazySingleton<JobSeekerRepository>(
      () => JobSeekerRepositoryImpl(
        remoteDataSource: sl(),
        mediaCompressionService: sl(),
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
    ..registerFactory(() => CompaniesBloc(getCompaniesUseCase: sl()))
    ..registerFactoryParam<CompanyDetailBloc, int, CompanyListingEntity?>(
      (companyId, initialCompany) => CompanyDetailBloc(
        getCompanyDetailUseCase: sl(),
        getCandidateProfileUseCase: sl(),
        applyToCompanyUseCase: sl(),
        companyId: companyId,
        initialCompany: initialCompany,
      ),
    )
    ..registerFactory(
      () => JobSeekerProfileBloc(
        getJobSeekerLookupsUseCase: sl(),
        getCandidateProfileUseCase: sl(),
        updateCandidateProfileUseCase: sl(),
        uploadCandidateDocumentUseCase: sl(),
        uploadCandidateVideoUseCase: sl(),
      ),
    )
    // ─── Candidate Search & Filter Feature ────────────────────────────────
    ..registerLazySingleton<CandidateSearchRemoteDataSource>(
      () => CandidateSearchRemoteDataSourceImpl(sl()),
    )
    ..registerLazySingleton<CandidateSearchRepository>(
      () => CandidateSearchRepositoryImpl(remoteDataSource: sl()),
    )
    ..registerLazySingleton(() => GetInitialCandidatesUseCase(sl()))
    ..registerLazySingleton(() => SearchCandidatesUseCase(sl()))
    ..registerLazySingleton(() => FilterCandidatesUseCase(sl()))
    ..registerLazySingleton(() => GetTopCountriesUseCase(sl()))
    ..registerLazySingleton(() => GetPopularProfessionsUseCase(sl()))
    ..registerFactory(
      () => CandidateSearchBloc(
        getInitialCandidatesUseCase: sl(),
        searchCandidatesUseCase: sl(),
        filterCandidatesUseCase: sl(),
        getTopCountriesUseCase: sl(),
        getPopularProfessionsUseCase: sl(),
      ),
    )
    // ─── Employer Candidate Detail & Contact Feature ───────────────────────
    ..registerLazySingleton<CandidateLocalDataSource>(
      CandidateLocalDataSourceImpl.new,
    )
    ..registerLazySingleton<CandidateRemoteDataSource>(
      () => CandidateRemoteDataSourceImpl(sl()),
    )
    ..registerLazySingleton<CandidateRepository>(
      () => CandidateRepositoryImpl(remoteDataSource: sl()),
    )
    ..registerLazySingleton(() => GetCandidateDetailUseCase(sl()))
    ..registerLazySingleton(() => SendContactRequestUseCase(sl()))
    ..registerLazySingleton(() => GetCompanyContactRequestsUseCase(sl()))
    ..registerLazySingleton(() => CompanyRequestsBloc(getRequestsUseCase: sl()))
    ..registerFactoryParam<CandidateDetailBloc, CandidateEntity, void>(
      (candidate, _) => CandidateDetailBloc(
        getCandidateDetailUseCase: sl(),
        sendContactRequestUseCase: sl(),
        getCompanyContactRequestsUseCase: sl(),
        localDataSource: sl(),
        companyRequestsBloc: sl(),
        initialCandidate: candidate,
        initialIsBookmarked: sl<BookmarksBloc>().state.bookmarkedIds.contains(
          candidate.id,
        ),
      ),
    )
    // ─── Bookmarks Feature ──────────────────────────────────────────────────
    ..registerLazySingleton<BookmarksLocalDataSource>(
      BookmarksLocalDataSourceImpl.new,
    )
    ..registerLazySingleton<BookmarksRemoteDataSource>(
      () => BookmarksRemoteDataSourceImpl(sl()),
    )
    ..registerLazySingleton<BookmarksRepository>(
      () => BookmarksRepositoryImpl(
        remoteDataSource: sl(),
        localDataSource: sl(),
      ),
    )
    ..registerLazySingleton(() => GetBookmarksUseCase(sl()))
    ..registerLazySingleton(() => ToggleBookmarkUseCase(sl()))
    ..registerLazySingleton(
      () =>
          BookmarksBloc(getBookmarksUseCase: sl(), toggleBookmarkUseCase: sl()),
    )
    // ─── Notifications Feature ──────────────────────────────────────────────
    ..registerLazySingleton<NotificationsRemoteDataSource>(
      () => NotificationsRemoteDataSourceImpl(sl()),
    )
    ..registerLazySingleton<NotificationsRepository>(
      () => NotificationsRepositoryImpl(remoteDataSource: sl()),
    )
    ..registerLazySingleton(() => GetNotificationsUseCase(sl()))
    ..registerLazySingleton(() => MarkNotificationAsReadUseCase(sl()))
    ..registerLazySingleton(() => MarkAllNotificationsAsReadUseCase(sl()))
    ..registerLazySingleton(() => DeleteNotificationUseCase(sl()))
    ..registerLazySingleton(() => DeleteAllNotificationsUseCase(sl()))
    ..registerLazySingleton(() => GetNotificationStatusUseCase(sl()))
    ..registerLazySingleton(() => SetNotificationStatusUseCase(sl()))
    ..registerLazySingleton(
      () => NotificationsBloc(
        getNotificationsUseCase: sl(),
        markNotificationAsReadUseCase: sl(),
        markAllNotificationsAsReadUseCase: sl(),
        deleteNotificationUseCase: sl(),
        deleteAllNotificationsUseCase: sl(),
        getNotificationStatusUseCase: sl(),
        setNotificationStatusUseCase: sl(),
      ),
    );
}
