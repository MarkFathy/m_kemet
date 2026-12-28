import 'dart:async';

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:m_kemet/features/auth/domain/usecases/password_reset/reset_password_usecase.dart';
import 'package:m_kemet/features/auth/domain/usecases/register/register_candidate_usecase.dart';
import 'package:m_kemet/features/auth/domain/usecases/register/register_company_usecase.dart';
import 'package:m_kemet/features/user_type_selection/domain/entities/user_type/user_type.dart';

part 'auth_event.freezed.dart';

@freezed
sealed class AuthEvent with _$AuthEvent {
  const factory AuthEvent.userTypeSet(UserType userType) = AuthUserTypeSet;

  const factory AuthEvent.pendingEmailSet(String email) = AuthPendingEmailSet;

  const factory AuthEvent.registerCandidateRequested(
    RegisterCandidateParams params,
  ) = RegisterCandidateRequested;

  const factory AuthEvent.registerCompanyRequested(
    RegisterCompanyParams params,
  ) = RegisterCompanyRequested;

  const factory AuthEvent.loginRequested({
    required String email,
    required String password,
    UserType? fallbackUserType,
  }) = LoginRequested;

  const factory AuthEvent.otpVerifyRequested({
    required String email,
    required String code,
    UserType? userType,
  }) = OtpVerifyRequested;

  const factory AuthEvent.otpResendRequested(
    String email, {
    @Default(false) bool isAutoResend,
  }) = OtpResendRequested;

  const factory AuthEvent.resetOtpResendRequested(String email) =
      ResetOtpResendRequested;

  const factory AuthEvent.forgotPasswordRequested(String email) =
      ForgotPasswordRequested;

  const factory AuthEvent.resetOtpVerifyRequested({
    required String email,
    required String code,
  }) = ResetOtpVerifyRequested;

  const factory AuthEvent.passwordResetRequested(ResetPasswordParams params) =
      PasswordResetRequested;

  const factory AuthEvent.profileFetchRequested() = ProfileFetchRequested;

  const factory AuthEvent.logoutRequested({Completer<void>? completion}) =
      LogoutRequested;

  const factory AuthEvent.deleteAccountRequested({
    Completer<bool>? completion,
  }) = DeleteAccountRequested;

  const factory AuthEvent.gendersFetchRequested() = GendersFetchRequested;

  const factory AuthEvent.countriesFetchRequested() = CountriesFetchRequested;

  const factory AuthEvent.termsFetchRequested() = TermsFetchRequested;
}
