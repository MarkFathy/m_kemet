import 'package:m_kemet/features/notifications/domain/entities/shared/notifications_failure.dart';
import 'package:m_kemet/features/notifications/presentation/notifications/bloc/notifications_state.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:material_ui/material_ui.dart';

extension NotificationsFailureL10n on NotificationsFailure {
  String toLocalizedMessage(BuildContext context) {
    final s = S.of(context);
    return switch (this) {
      NetworkNotificationsFailure() => s.noInternetTitle,
      CancelledNotificationsFailure() => '',
      NotFoundNotificationsFailure() => s.serverErrorTitle,
      InvalidResponseNotificationsFailure() => s.invalidServerResponse,
      ServerNotificationsFailure(:final backendMessage) =>
        (backendMessage != null && backendMessage.trim().isNotEmpty)
            ? backendMessage
            : s.serverErrorTitle,
    };
  }
}

extension NotificationsFeedbackL10n on NotificationsFeedback {
  String toLocalizedMessage(BuildContext context) {
    final s = S.of(context);
    return switch (this) {
      NotificationsFeedback.markedAllRead => s.notificationsMarkAllSuccess,
      NotificationsFeedback.deletedAll => s.notificationsDeleteAllSuccess,
    };
  }
}
