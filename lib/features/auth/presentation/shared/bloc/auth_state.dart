import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:m_kemet/features/auth/domain/entities/auth/auth_entity.dart';
import 'package:m_kemet/features/auth/domain/entities/auth/user_entity.dart';
import 'package:m_kemet/features/auth/domain/entities/lookups/gender_entity.dart';
import 'package:m_kemet/features/auth/domain/entities/shared/auth_failure.dart';
import 'package:m_kemet/features/auth/domain/entities/shared/auth_feedback.dart';
import 'package:m_kemet/features/auth/domain/entities/terms/term_entity.dart';
import 'package:m_kemet/features/user_type_selection/domain/entities/user_type/user_type.dart';
import 'package:m_kemet/shared/domain/entities/country_entity.dart';

part 'auth_state.freezed.dart';

enum AuthStatus {
  initial,
  loading,
  registerSuccess,
  loginSuccess,
  otpRequired,
  otpSent,
  otpResent,
  otpCooldownActive,
  otpExpired,
  otpAlreadyVerified,
  otpVerified,
  resetOtpVerified,
  passwordResetSuccess,
  authenticated,
  unauthenticated,
  error,
}

@freezed
abstract class AuthState with _$AuthState {
  const AuthState._();

  const factory AuthState({
    @Default(AuthStatus.initial) AuthStatus status,
    AuthEntity? authEntity,
    UserEntity? user,
    AuthFailure? failure,
    AuthFeedback? feedback,
    String? pendingEmail,
    UserType? userType,
    @Default(false) bool shouldAutoResendOtp,
    int? otpCooldownSeconds,
    @Default(<GenderEntity>[]) List<GenderEntity> genders,
    @Default(false) bool gendersLoading,
    @Default(<CountryEntity>[]) List<CountryEntity> countries,
    @Default(false) bool countriesLoading,
    @Default(false) bool resendOtpLoading,
    @Default(false) bool resetPasswordLoading,
    @Default(<TermEntity>[]) List<TermEntity> terms,
    @Default(false) bool termsLoading,
  }) = _AuthState;

  bool get isLoading => status == AuthStatus.loading;
}
