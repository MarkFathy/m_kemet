import 'package:freezed_annotation/freezed_annotation.dart';

part 'auth_feedback.freezed.dart';

@freezed
sealed class AuthFeedback with _$AuthFeedback {
  const factory AuthFeedback.message(String text) = MessageAuthFeedback;
  const factory AuthFeedback.otpSent() = OtpSentAuthFeedback;
  const factory AuthFeedback.registered() = RegisteredAuthFeedback;
  const factory AuthFeedback.loggedIn() = LoggedInAuthFeedback;
  const factory AuthFeedback.otpVerified() = OtpVerifiedAuthFeedback;
}
