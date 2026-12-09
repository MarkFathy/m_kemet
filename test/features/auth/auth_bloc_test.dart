import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:m_kemet/src/core/error/exceptions.dart';
import 'package:m_kemet/src/core/error/failure.dart';
import 'package:m_kemet/src/features/auth/domain/entities/auth_entity.dart';
import 'package:m_kemet/src/features/auth/domain/entities/gender_entity.dart';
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
import 'package:m_kemet/src/features/auth/presentation/bloc/auth_event.dart';
import 'package:m_kemet/src/features/auth/presentation/bloc/auth_state.dart';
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
        phone: '',
        password: '',
        passwordConfirmation: '',
        currentCountryId: 0,
        birthDate: '',
        genderId: 0,
      ),
    );
    registerFallbackValue(const LoginParams(phone: '', password: ''));
  });

  setUp(() {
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
    expect(bloc.state.errorMessage, 'cannot delete');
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

  test('registerCandidate without token falls back to login', () async {
    const params = RegisterCandidateParams(
      name: 'Ahmed',
      phone: '01000000000',
      password: 'secret',
      passwordConfirmation: 'secret',
      currentCountryId: 1,
      birthDate: '1990-01-01',
      genderId: 1,
    );
    when(() => registerCandidate.call(params))
        .thenAnswer((_) async => const Right(AuthEntity()));
    when(() => login.call(any())).thenAnswer(
      (_) async =>
          const Left(ServerFailure(ServerException(401, 'bad login', null))),
    );
    final bloc = build();

    await (bloc..add(const RegisterCandidateRequested(params))).stream
        .firstWhere((s) => s.status == AuthStatus.error);

    verify(() => login.call(any())).called(1);
    expect(bloc.state.errorMessage, 'bad login');
    await bloc.close();
  });
}
