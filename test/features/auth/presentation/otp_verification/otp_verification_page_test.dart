import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:m_kemet/core/di/service_locator.dart';
import 'package:m_kemet/core/theme/app_theme.dart';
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
import 'package:m_kemet/features/auth/presentation/login/login_page.dart';
import 'package:m_kemet/features/auth/presentation/otp_verification/otp_verification_page.dart';
import 'package:m_kemet/features/auth/presentation/shared/bloc/auth_bloc.dart';
import 'package:m_kemet/features/auth/presentation/shared/bloc/otp_cooldown_tracker.dart';
import 'package:m_kemet/features/user_type_selection/domain/entities/user_type/user_type.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:material_ui/material_ui.dart';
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

Widget _wrapTestApp(Widget child) => MaterialApp(
  theme: AppTheme.light,
  locale: const Locale('ar'),
  supportedLocales: S.delegate.supportedLocales,
  localizationsDelegates: const [
    S.delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
  ],
  home: child,
);

void main() {
  late _MockResendOtp resendOtp;

  setUpAll(() {
    registerFallbackValue(const ResendOtpParams(email: ''));
  });

  setUp(() async {
    OtpCooldownTracker.clearAll();
    await sl.reset();
    resendOtp = _MockResendOtp();
    when(() => resendOtp.call(any()))
        .thenAnswer((_) async => const Right('OTP resent'));

    sl.registerFactory<AuthBloc>(
      () => AuthBloc(
        registerCandidateUseCase: _MockRegisterCandidate(),
        registerCompanyUseCase: _MockRegisterCompany(),
        loginUseCase: _MockLogin(),
        verifyOtpUseCase: _MockVerifyOtp(),
        resendOtpUseCase: resendOtp,
        forgotPasswordUseCase: _MockForgotPassword(),
        verifyResetOtpUseCase: _MockVerifyResetOtp(),
        resetPasswordUseCase: _MockResetPassword(),
        getProfileUseCase: _MockGetProfile(),
        logoutUseCase: _MockLogout(),
        deleteAccountUseCase: _MockDeleteAccount(),
        getGendersUseCase: _MockGetGenders(),
        getCountriesUseCase: _MockGetCountries(),
        getTermsUseCase: _MockGetTerms(),
      ),
    );
  });

  tearDown(() async {
    await sl.reset();
  });

  testWidgets('LoginPage uses email input and shows forgot password button', (
    tester,
  ) async {
    await tester.pumpWidget(
      _wrapTestApp(const LoginPage(userType: UserType.jobSeeker)),
    );
    await tester.pumpAndSettle();

    expect(find.byIcon(Icons.email_outlined), findsOneWidget);
    expect(find.byIcon(Icons.phone_outlined), findsNothing);
    expect(find.text('نسيت كلمة المرور؟'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets(
    'OtpVerificationPage auto-resends OTP when opened from unverified login',
    (tester) async {
      await tester.pumpWidget(
        _wrapTestApp(
          const OtpVerificationPage(
            args: OtpScreenArgs(
              email: 'unverified@example.com',
              userType: UserType.jobSeeker,
              flowType: OtpFlowType.unverifiedLogin,
              autoResend: true,
            ),
          ),
        ),
      );
      await tester.pump();
      await tester.pump();

      verify(
        () => resendOtp.call(
          const ResendOtpParams(email: 'unverified@example.com'),
        ),
      ).called(1);
      expect(find.text('unverified@example.com'), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'OtpVerificationPage does NOT auto-resend on fresh registration',
    (tester) async {
      await tester.pumpWidget(
        _wrapTestApp(
          const OtpVerificationPage(
            args: OtpScreenArgs(
              email: 'newuser@example.com',
              userType: UserType.jobSeeker,
            ),
          ),
        ),
      );
      await tester.pump();
      await tester.pump();

      verifyNever(() => resendOtp.call(any()));
      expect(find.text('newuser@example.com'), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
  );
}
