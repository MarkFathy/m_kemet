import 'dart:async';

import 'package:m_kemet/src/features/auth/domain/usecases/register_candidate_usecase.dart';
import 'package:m_kemet/src/features/auth/domain/usecases/register_company_usecase.dart';
import 'package:m_kemet/src/features/auth/domain/usecases/reset_password_usecase.dart';
import 'package:m_kemet/src/features/user_type_selection/domain/entities/user_type.dart';

sealed class AuthEvent {
  const AuthEvent();
}

class AuthUserTypeSet extends AuthEvent {
  final UserType userType;

  const AuthUserTypeSet(this.userType);
}

class AuthPendingEmailSet extends AuthEvent {
  final String email;

  const AuthPendingEmailSet(this.email);
}

class RegisterCandidateRequested extends AuthEvent {
  final RegisterCandidateParams params;

  const RegisterCandidateRequested(this.params);
}

class RegisterCompanyRequested extends AuthEvent {
  final RegisterCompanyParams params;

  const RegisterCompanyRequested(this.params);
}

class LoginRequested extends AuthEvent {
  final String email;
  final String password;
  final UserType? fallbackUserType;

  const LoginRequested({
    required this.email,
    required this.password,
    this.fallbackUserType,
  });
}

class OtpVerifyRequested extends AuthEvent {
  final String email;
  final String code;
  final UserType? userType;

  const OtpVerifyRequested({
    required this.email,
    required this.code,
    this.userType,
  });
}

class OtpResendRequested extends AuthEvent {
  final String email;
  final bool isAutoResend;

  const OtpResendRequested(this.email, {this.isAutoResend = false});
}

class ResetOtpResendRequested extends AuthEvent {
  final String email;

  const ResetOtpResendRequested(this.email);
}

class ForgotPasswordRequested extends AuthEvent {
  final String email;

  const ForgotPasswordRequested(this.email);
}

class ResetOtpVerifyRequested extends AuthEvent {
  final String email;
  final String code;

  const ResetOtpVerifyRequested({required this.email, required this.code});
}

class PasswordResetRequested extends AuthEvent {
  final ResetPasswordParams params;

  const PasswordResetRequested(this.params);
}

class ProfileFetchRequested extends AuthEvent {
  const ProfileFetchRequested();
}

class LogoutRequested extends AuthEvent {
  final Completer<void>? completion;

  const LogoutRequested({this.completion});
}

class DeleteAccountRequested extends AuthEvent {
  final Completer<bool>? completion;

  const DeleteAccountRequested({this.completion});
}

class GendersFetchRequested extends AuthEvent {
  const GendersFetchRequested();
}

class CountriesFetchRequested extends AuthEvent {
  const CountriesFetchRequested();
}

class TermsFetchRequested extends AuthEvent {
  const TermsFetchRequested();
}
