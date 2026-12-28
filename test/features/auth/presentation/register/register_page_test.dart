import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:m_kemet/core/di/service_locator.dart';
import 'package:m_kemet/core/theme/app_theme.dart';
import 'package:m_kemet/core/widgets/buttons/custom_button.dart';
import 'package:m_kemet/features/auth/domain/entities/lookups/gender_entity.dart';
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
import 'package:m_kemet/features/auth/presentation/register/register_page.dart';
import 'package:m_kemet/features/auth/presentation/register/widgets/candidate_register_fields.dart';
import 'package:m_kemet/features/auth/presentation/register/widgets/terms_and_privacy_row.dart';
import 'package:m_kemet/features/auth/presentation/shared/bloc/auth_bloc.dart';
import 'package:m_kemet/features/auth/presentation/shared/widgets/auth_header.dart';
import 'package:m_kemet/features/auth/presentation/shared/widgets/auth_switch_prompt.dart';
import 'package:m_kemet/features/user_type_selection/domain/entities/user_type/user_type.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:m_kemet/shared/domain/entities/country_entity.dart';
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
  late _MockGetGenders getGenders;
  late _MockGetCountries getCountries;

  setUp(() async {
    await sl.reset();
    getGenders = _MockGetGenders();
    getCountries = _MockGetCountries();

    when(getGenders.call).thenAnswer(
      (_) async => const Right([
        GenderEntity(id: 1, name: 'ذكر'),
        GenderEntity(id: 2, name: 'أنثى'),
      ]),
    );
    when(getCountries.call).thenAnswer(
      (_) async => const Right([
        CountryEntity(id: 1, name: 'مصر', flag: '🇪🇬'),
      ]),
    );

    sl.registerFactory<AuthBloc>(
      () => AuthBloc(
        registerCandidateUseCase: _MockRegisterCandidate(),
        registerCompanyUseCase: _MockRegisterCompany(),
        loginUseCase: _MockLogin(),
        verifyOtpUseCase: _MockVerifyOtp(),
        resendOtpUseCase: _MockResendOtp(),
        forgotPasswordUseCase: _MockForgotPassword(),
        verifyResetOtpUseCase: _MockVerifyResetOtp(),
        resetPasswordUseCase: _MockResetPassword(),
        getProfileUseCase: _MockGetProfile(),
        logoutUseCase: _MockLogout(),
        deleteAccountUseCase: _MockDeleteAccount(),
        getGendersUseCase: getGenders,
        getCountriesUseCase: getCountries,
        getTermsUseCase: _MockGetTerms(),
      ),
    );
  });

  tearDown(() async {
    await sl.reset();
  });

  testWidgets('renders full registration form for job seeker', (tester) async {
    await tester.pumpWidget(
      _wrapTestApp(const RegisterPage(userType: UserType.jobSeeker)),
    );
    await tester.pumpAndSettle();

    expect(find.byType(Form), findsOneWidget);
    expect(find.byType(AuthHeader), findsOneWidget);
    expect(find.byIcon(Icons.email_outlined), findsOneWidget);
    expect(find.byIcon(Icons.phone_outlined), findsOneWidget);
    expect(find.byType(CandidateRegisterFields), findsOneWidget);
    expect(find.byType(TermsAndPrivacyRow), findsOneWidget);
    expect(find.byType(CustomButton), findsOneWidget);
    expect(find.byType(AuthSwitchPrompt), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('renders employer form without candidate-only fields', (
    tester,
  ) async {
    await tester.pumpWidget(
      _wrapTestApp(const RegisterPage(userType: UserType.employer)),
    );
    await tester.pumpAndSettle();

    expect(find.byType(Form), findsOneWidget);
    expect(find.byType(AuthHeader), findsOneWidget);
    expect(find.byIcon(Icons.email_outlined), findsOneWidget);
    expect(find.byIcon(Icons.phone_outlined), findsOneWidget);
    expect(find.byType(CandidateRegisterFields), findsNothing);
    expect(find.byType(TermsAndPrivacyRow), findsOneWidget);
    expect(find.byType(CustomButton), findsOneWidget);
    expect(find.byType(AuthSwitchPrompt), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
