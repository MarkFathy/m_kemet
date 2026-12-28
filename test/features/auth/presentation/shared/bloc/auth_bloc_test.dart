import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:m_kemet/core/error/exceptions.dart';
import 'package:m_kemet/core/error/failure.dart';
import 'package:m_kemet/features/auth/domain/entities/auth/auth_entity.dart';
import 'package:m_kemet/features/auth/domain/entities/auth/user_entity.dart';
import 'package:m_kemet/features/auth/domain/entities/lookups/gender_entity.dart';
import 'package:m_kemet/features/auth/domain/entities/shared/auth_failure.dart';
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
import 'package:m_kemet/features/auth/presentation/shared/bloc/auth_event.dart';
import 'package:m_kemet/features/auth/presentation/shared/bloc/auth_state.dart';
import 'package:m_kemet/features/auth/presentation/shared/bloc/otp_cooldown_tracker.dart';
import 'package:m_kemet/features/user_type_selection/domain/entities/user_type/user_type.dart';
import 'package:mocktail/mocktail.dart';

class _MockRegisterCandidate extends Mock implements RegisterCandidateUseCase {}

class _MockRegisterCompany extends Mock implements RegisterCompanyUseCase {}

class _MockLogin extends Mock implements LoginUseCase {}

class _MockVerifyOtp extends Mock implements VerifyOtpUseCase {}

class _MockResendOtp extends Mock implements ResendOtpUseCase {}

class _MockForgotPassword extends Mock implements ForgotPasswordUseCase {}

class _MockVerifyResetOtp extends Mock implements VerifyResetOtpUseCase {}

class _MockResetPassword extends Mock implements ResetPasswordUseCase {}

class _MockGetProfile extends Mock implements GetProfileUseCase {}

class _MockLogout extends Mock implements LogoutUseCase {}

class _MockDeleteAccount extends Mock implements DeleteAccountUseCase {}

class _MockGetGenders extends Mock implements GetGendersUseCase {}

class _MockGetCountries extends Mock implements GetCountriesUseCase {}

class _MockGetTerms extends Mock implements GetTermsUseCase {}

void main() {
  late _MockRegisterCandidate registerCandidate;
  late _MockRegisterCompany registerCompany;
  late _MockLogin login;
  late _MockVerifyOtp verifyOtp;
  late _MockResendOtp resendOtp;
  late _MockForgotPassword forgotPassword;
  late _MockVerifyResetOtp verifyResetOtp;
  late _MockResetPassword resetPassword;
  late _MockGetProfile getProfile;
  late _MockLogout logout;
  late _MockDeleteAccount deleteAccount;
  late _MockGetGenders getGenders;
  late _MockGetCountries getCountries;
  late _MockGetTerms getTerms;

  AuthBloc build() => AuthBloc(
    registerCandidateUseCase: registerCandidate,
    registerCompanyUseCase: registerCompany,
    loginUseCase: login,
    verifyOtpUseCase: verifyOtp,
    resendOtpUseCase: resendOtp,
    forgotPasswordUseCase: forgotPassword,
    verifyResetOtpUseCase: verifyResetOtp,
    resetPasswordUseCase: resetPassword,
    getProfileUseCase: getProfile,
    logoutUseCase: logout,
    deleteAccountUseCase: deleteAccount,
    getGendersUseCase: getGenders,
    getCountriesUseCase: getCountries,
    getTermsUseCase: getTerms,
  );

  setUpAll(() {
    registerFallbackValue(
      const RegisterCandidateParams(
        name: '',
        email: '',
        password: '',
        passwordConfirmation: '',
        currentCountryId: 0,
        birthDate: '',
        genderId: 0,
      ),
    );
    registerFallbackValue(
      const RegisterCompanyParams(
        name: '',
        email: '',
        password: '',
        passwordConfirmation: '',
      ),
    );
    registerFallbackValue(const LoginParams(email: '', password: ''));
    registerFallbackValue(const VerifyOtpParams(email: '', code: ''));
    registerFallbackValue(const ResendOtpParams(email: ''));
    registerFallbackValue(const ForgotPasswordParams(email: ''));
  });

  setUp(() {
    OtpCooldownTracker.clearAll();
    registerCandidate = _MockRegisterCandidate();
    registerCompany = _MockRegisterCompany();
    login = _MockLogin();
    verifyOtp = _MockVerifyOtp();
    resendOtp = _MockResendOtp();
    forgotPassword = _MockForgotPassword();
    verifyResetOtp = _MockVerifyResetOtp();
    resetPassword = _MockResetPassword();
    getProfile = _MockGetProfile();
    logout = _MockLogout();
    deleteAccount = _MockDeleteAccount();
    getGenders = _MockGetGenders();
    getCountries = _MockGetCountries();
    getTerms = _MockGetTerms();
  });

  test('deleteAccount returns false and emits error on failure', () async {
    when(() => deleteAccount.call()).thenAnswer(
      (_) async => const Left(
        ServerFailure(ServerException(500, 'cannot delete', null)),
      ),
    );
    final bloc = build();

    final result = await bloc.deleteAccount();

    expect(result, isFalse);
    expect(bloc.state.status, AuthStatus.error);
    expect(
      bloc.state.failure,
      const AuthFailure.server(statusCode: 500, backendMessage: 'cannot delete'),
    );
    await bloc.close();
  });

  test('deleteAccount returns true and unauthenticates on success', () async {
    when(() => deleteAccount.call()).thenAnswer((_) async => const Right(null));
    final bloc = build();

    final result = await bloc.deleteAccount();

    expect(result, isTrue);
    expect(bloc.state.status, AuthStatus.unauthenticated);
    await bloc.close();
  });

  test('fetchGenders populates genders and clears loading', () async {
    when(() => getGenders.call()).thenAnswer(
      (_) async => const Right([
        GenderEntity(id: 1, name: 'male'),
        GenderEntity(id: 2, name: 'female'),
      ]),
    );
    final bloc = build();

    await bloc.fetchGenders();
    await bloc.stream.firstWhere(
      (s) => !s.gendersLoading && s.genders.isNotEmpty,
    );

    expect(bloc.state.genders.length, 2);
    expect(bloc.state.gendersLoading, isFalse);
    await bloc.close();
  });

  test(
    'registerCandidate without token emits otpRequired without calling login',
    () async {
      const params = RegisterCandidateParams(
        name: 'Ahmed',
        email: 'Ahmed@Example.com',
        phone: '01000000000',
        password: 'Password123#',
        passwordConfirmation: 'Password123#',
        currentCountryId: 1,
        birthDate: '1990-01-01',
        genderId: 1,
      );
      when(() => registerCandidate.call(any())).thenAnswer(
        (_) async => const Right(AuthEntity(message: 'OTP sent to email')),
      );
      final bloc = build();

      await (bloc..add(const RegisterCandidateRequested(params))).stream
          .firstWhere((s) => s.status == AuthStatus.otpRequired);

      verifyNever(() => login.call(any()));
      expect(bloc.state.pendingEmail, 'ahmed@example.com');
      expect(bloc.state.shouldAutoResendOtp, isFalse);
      expect(bloc.state.userType, UserType.jobSeeker);
      expect(
        OtpCooldownTracker.remainingSeconds('ahmed@example.com'),
        greaterThan(0),
      );
      await bloc.close();
    },
  );

  test(
    'registerCompany without token emits otpRequired for employer',
    () async {
      const params = RegisterCompanyParams(
        name: 'Kemet Tech',
        email: 'hr@kemet.com',
        phone: '0501234567',
        password: 'Password123#',
        passwordConfirmation: 'Password123#',
      );
      when(() => registerCompany.call(any())).thenAnswer(
        (_) async => const Right(AuthEntity(message: 'OTP sent')),
      );
      final bloc = build();

      await (bloc..add(const RegisterCompanyRequested(params))).stream
          .firstWhere((s) => s.status == AuthStatus.otpRequired);

      expect(bloc.state.pendingEmail, 'hr@kemet.com');
      expect(bloc.state.userType, UserType.employer);
      expect(bloc.state.shouldAutoResendOtp, isFalse);
      await bloc.close();
    },
  );

  test(
    'login with unverified account emits otpRequired with autoResend=true',
    () async {
      when(() => login.call(any())).thenAnswer(
        (_) async => const Left(
          ServerFailure(
            FetchDataException(
              403,
              'حسابك غير مفعل، يرجى تفعيل البريد الإلكتروني',
              null,
            ),
          ),
        ),
      );
      final bloc = build();

      await (bloc..add(
            const LoginRequested(
              email: 'User@Example.com',
              password: 'Password123#',
              fallbackUserType: UserType.jobSeeker,
            ),
          ))
          .stream
          .firstWhere((s) => s.status == AuthStatus.otpRequired);

      expect(bloc.state.pendingEmail, 'user@example.com');
      expect(bloc.state.shouldAutoResendOtp, isTrue);
      await bloc.close();
    },
  );

  test(
    'login with wrong password emits error and does NOT trigger OTP',
    () async {
      when(() => login.call(any())).thenAnswer(
        (_) async => const Left(
          ServerFailure(
            UnauthorizedException(401, 'بيانات الدخول غير صحيحة', null),
          ),
        ),
      );
      final bloc = build();

      await (bloc..add(
            const LoginRequested(
              email: 'user@example.com',
              password: 'WrongPassword',
              fallbackUserType: UserType.jobSeeker,
            ),
          ))
          .stream
          .firstWhere((s) => s.status == AuthStatus.error);

      expect(bloc.state.status, AuthStatus.error);
      expect(
        bloc.state.failure,
        const AuthFailure.server(
          statusCode: 401,
          backendMessage: 'بيانات الدخول غير صحيحة',
        ),
      );
      await bloc.close();
    },
  );

  test(
    'resendOtp respects active local cooldown without hitting backend',
    () async {
      OtpCooldownTracker.recordSent('user@example.com', seconds: 90);
      final bloc = build();

      await (bloc..add(
            const OtpResendRequested('user@example.com', isAutoResend: true),
          ))
          .stream
          .firstWhere((s) => s.status == AuthStatus.otpCooldownActive);

      verifyNever(() => resendOtp.call(any()));
      expect(bloc.state.otpCooldownSeconds, greaterThan(0));
      await bloc.close();
    },
  );

  test(
    'resendOtp maps backend 429 cooldown to otpCooldownActive with seconds',
    () async {
      when(() => resendOtp.call(any())).thenAnswer(
        (_) async => const Left(
          ServerFailure(
            FetchDataException(
              429,
              'يرجى الانتظار 75 ثانية قبل إعادة الإرسال',
              null,
              retryAfterSeconds: 75,
            ),
          ),
        ),
      );
      final bloc = build();

      await (bloc..add(const OtpResendRequested('user@example.com'))).stream
          .firstWhere((s) => s.status == AuthStatus.otpCooldownActive);

      expect(bloc.state.otpCooldownSeconds, 75);
      await bloc.close();
    },
  );

  test(
    'verifyOtp normalizes Arabic-Indic numerals and emits otpVerified',
    () async {
      when(() => verifyOtp.call(any())).thenAnswer(
        (_) async => const Right(
          AuthEntity(
            accessToken: 'tok_verified',
            user: UserEntity(
              id: '1',
              email: 'user@example.com',
              name: 'Ahmed',
              userType: UserType.jobSeeker,
              isVerified: true,
            ),
          ),
        ),
      );
      final bloc = build();

      await (bloc..add(
            const OtpVerifyRequested(
              email: 'User@Example.com',
              code: ' ١٢٣٤٥٦ ',
              userType: UserType.jobSeeker,
            ),
          ))
          .stream
          .firstWhere((s) => s.status == AuthStatus.otpVerified);

      final captured =
          verify(() => verifyOtp.call(captureAny())).captured.single
              as VerifyOtpParams;
      expect(captured.email, 'user@example.com');
      expect(captured.code, '123456');
      await bloc.close();
    },
  );

  test(
    'verifyOtp classifies expired and already-verified backend errors',
    () async {
      when(() => verifyOtp.call(any())).thenAnswer(
        (_) async => const Left(
          ServerFailure(
            BadRequestException(400, 'انتهت صلاحية رمز التحقق', null),
          ),
        ),
      );
      final bloc = build();

      await (bloc..add(
            const OtpVerifyRequested(email: 'user@example.com', code: '123456'),
          ))
          .stream
          .firstWhere((s) => s.status == AuthStatus.otpExpired);
      expect(bloc.state.otpCooldownSeconds, 0);

      when(() => verifyOtp.call(any())).thenAnswer(
        (_) async => const Left(
          ServerFailure(BadRequestException(400, 'الحساب مفعل بالفعل', null)),
        ),
      );
      await (bloc..add(
            const OtpVerifyRequested(email: 'user@example.com', code: '123456'),
          ))
          .stream
          .firstWhere((s) => s.status == AuthStatus.otpAlreadyVerified);
      await bloc.close();
    },
  );

  test(
    'resendResetOtp calls forgotPasswordUseCase instead of resendOtpUseCase',
    () async {
      when(() => forgotPassword.call(any()))
          .thenAnswer((_) async => const Right('Reset code sent'));
      final bloc = build();

      await (bloc..add(const ResetOtpResendRequested('user@example.com'))).stream
          .firstWhere((s) => s.status == AuthStatus.otpResent);

      verify(() => forgotPassword.call(any())).called(1);
      verifyNever(() => resendOtp.call(any()));
      await bloc.close();
    },
  );

  test(
    'login maps local_role_mismatch responseData to AuthFailure.roleMismatch',
    () async {
      when(() => login.call(any())).thenAnswer(
        (_) async => const Left(
          ServerFailure(
            ServerException(
              403,
              '',
              null,
              responseData: {
                'local_role_mismatch': true,
                'expected_user_type': 'jobSeeker',
              },
            ),
          ),
        ),
      );
      final bloc = build();

      await (bloc..add(
            const LoginRequested(
              email: 'user@example.com',
              password: 'Password123#',
              fallbackUserType: UserType.jobSeeker,
            ),
          ))
          .stream
          .firstWhere((s) => s.status == AuthStatus.error);

      expect(bloc.state.failure, const AuthFailure.roleMismatch(UserType.jobSeeker));
      await bloc.close();
    },
  );

  test(
    'verifyOtp maps local_role_mismatch responseData to AuthFailure.roleMismatch',
    () async {
      when(() => verifyOtp.call(any())).thenAnswer(
        (_) async => const Left(
          ServerFailure(
            ServerException(
              403,
              '',
              null,
              responseData: {
                'local_role_mismatch': true,
                'expected_user_type': 'employer',
              },
            ),
          ),
        ),
      );
      final bloc = build();

      await (bloc..add(
            const OtpVerifyRequested(
              email: 'user@example.com',
              code: '123456',
              userType: UserType.employer,
            ),
          ))
          .stream
          .firstWhere((s) => s.status == AuthStatus.error);

      expect(bloc.state.failure, const AuthFailure.roleMismatch(UserType.employer));
      await bloc.close();
    },
  );
}
