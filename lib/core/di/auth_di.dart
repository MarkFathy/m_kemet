import 'package:get_it/get_it.dart';
import 'package:m_kemet/features/auth/data/datasources/auth_local_data_source.dart';
import 'package:m_kemet/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:m_kemet/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:m_kemet/features/auth/domain/repositories/auth_repository.dart';
import 'package:m_kemet/features/auth/domain/usecases/account/delete_account_usecase.dart';
import 'package:m_kemet/features/auth/domain/usecases/account/get_profile_usecase.dart';
import 'package:m_kemet/features/auth/domain/usecases/account/logout_usecase.dart';
import 'package:m_kemet/features/auth/domain/usecases/login/login_usecase.dart';
import 'package:m_kemet/features/auth/domain/usecases/lookups/get_countries_usecase.dart';
import 'package:m_kemet/features/auth/domain/usecases/lookups/get_genders_usecase.dart';
import 'package:m_kemet/features/auth/domain/usecases/otp/resend_otp_usecase.dart';
import 'package:m_kemet/features/auth/domain/usecases/otp/verify_otp_usecase.dart';
import 'package:m_kemet/features/auth/domain/usecases/otp/verify_reset_otp_usecase.dart';
import 'package:m_kemet/features/auth/domain/usecases/password_reset/forgot_password_usecase.dart';
import 'package:m_kemet/features/auth/domain/usecases/password_reset/reset_password_usecase.dart';
import 'package:m_kemet/features/auth/domain/usecases/register/register_candidate_usecase.dart';
import 'package:m_kemet/features/auth/domain/usecases/register/register_company_usecase.dart';
import 'package:m_kemet/features/auth/domain/usecases/terms/get_terms_usecase.dart';
import 'package:m_kemet/features/auth/presentation/shared/bloc/auth_bloc.dart';
import 'package:m_kemet/features/onboarding/data/datasources/onboarding_local_data_source.dart';
import 'package:m_kemet/features/onboarding/data/repositories/onboarding_repository_impl.dart';
import 'package:m_kemet/features/onboarding/domain/repositories/onboarding_repository.dart';
import 'package:m_kemet/features/onboarding/domain/usecases/onboarding/complete_onboarding_usecase.dart';
import 'package:m_kemet/features/onboarding/domain/usecases/onboarding/get_onboarding_data_usecase.dart';
import 'package:m_kemet/features/onboarding/domain/usecases/onboarding/is_onboarding_completed_usecase.dart';
import 'package:m_kemet/features/onboarding/presentation/onboarding/bloc/onboarding_bloc.dart';
import 'package:m_kemet/features/user_type_selection/data/datasources/user_type_local_data_source.dart';
import 'package:m_kemet/features/user_type_selection/data/repositories/user_type_repository_impl.dart';
import 'package:m_kemet/features/user_type_selection/domain/repositories/user_type_repository.dart';
import 'package:m_kemet/features/user_type_selection/domain/usecases/user_type/save_user_type_usecase.dart';
import 'package:m_kemet/features/user_type_selection/presentation/selection/bloc/user_type_bloc.dart';

void registerAuthDependencies(GetIt sl) {
  sl
    // ─── Onboarding Feature ────────────────────────────────────────────────
    ..registerLazySingleton<OnboardingLocalDataSource>(
      () => OnboardingLocalDataSourceImpl(sl()),
    )
    ..registerLazySingleton<OnboardingRepository>(
      () => OnboardingRepositoryImpl(sl()),
    )
    ..registerLazySingleton(() => GetOnboardingDataUseCase(sl()))
    ..registerLazySingleton(() => CompleteOnboardingUseCase(sl()))
    ..registerLazySingleton(() => IsOnboardingCompletedUseCase(sl()))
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
    );
}
