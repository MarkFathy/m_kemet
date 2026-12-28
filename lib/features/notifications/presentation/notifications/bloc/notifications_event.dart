import 'dart:async';

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:m_kemet/features/notifications/domain/entities/notifications/notification_entity.dart';

part 'notifications_event.freezed.dart';

@freezed
sealed class NotificationsEvent with _$NotificationsEvent {
  const factory NotificationsEvent.listRequested({
    Completer<void>? completion,
  }) = NotificationsListRequested;

  const factory NotificationsEvent.statusLoadRequested() =
      NotificationsStatusLoadRequested;

  const factory NotificationsEvent.statusToggleRequested(bool enable) =
      NotificationsStatusToggleRequested;

  const factory NotificationsEvent.filterChanged(int index) =
      NotificationsFilterChanged;

  const factory NotificationsEvent.markReadRequested(String id) =
      NotificationsMarkReadRequested;

  const factory NotificationsEvent.markAllReadRequested() =
      NotificationsMarkAllReadRequested;

  const factory NotificationsEvent.deleteRequested(String id) =
      NotificationsDeleteRequested;

  const factory NotificationsEvent.localRemoved(String id) =
      NotificationsLocalRemoved;

  const factory NotificationsEvent.restoreRequested(
    int index,
    NotificationEntity item,
  ) = NotificationsRestoreRequested;

  const factory NotificationsEvent.deleteAllRequested() =
      NotificationsDeleteAllRequested;

  const factory NotificationsEvent.sessionReset() = NotificationsSessionReset;
}
