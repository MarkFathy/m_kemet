import 'package:m_kemet/features/auth/domain/entities/shared/auth_failure.dart';
import 'package:m_kemet/features/auth/domain/entities/shared/auth_feedback.dart';
import 'package:m_kemet/features/user_type_selection/domain/entities/user_type/user_type.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:material_ui/material_ui.dart';

extension AuthFailureL10n on AuthFailure {
  String toLocalizedMessage(BuildContext context) {
    final s = S.of(context);
    return switch (this) {
      ServerAuthFailure(:final backendMessage) =>
        (backendMessage != null && backendMessage.trim().isNotEmpty)
            ? backendMessage
            : s.serverErrorTitle,
      RoleMismatchAuthFailure(:final expectedUserType) =>
        expectedUserType == UserType.jobSeeker
            ? s.userTypeMismatchCompanyError
            : s.userTypeMismatchCandidateError,
    };
  }
}

extension AuthFeedbackL10n on AuthFeedback {
  String toLocalizedMessage(BuildContext context) {
    final s = S.of(context);
    return switch (this) {
      MessageAuthFeedback(:final text) => text,
      OtpSentAuthFeedback() => s.otpSentSuccess,
      RegisteredAuthFeedback() => s.registrationSuccessMessage,
      LoggedInAuthFeedback() => s.loginSuccessMessage,
      OtpVerifiedAuthFeedback() => s.otpVerifiedSuccessMessage,
    };
  }
}
