import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:m_kemet/features/notifications/domain/entities/notifications/notification_entity.dart';
import 'package:m_kemet/features/notifications/domain/entities/shared/notifications_failure.dart';

part 'notifications_state.freezed.dart';

enum NotificationListStatus { initial, loading, success, failure }

enum NotificationsFeedback { markedAllRead, deletedAll }

@freezed
abstract class NotificationsState with _$NotificationsState {
  const NotificationsState._();

  const factory NotificationsState({
    @Default(NotificationListStatus.initial) NotificationListStatus status,
    @Default(<NotificationEntity>[]) List<NotificationEntity> notifications,
    @Default(0) int selectedFilterIndex,
    @Default(true) bool notificationsEnabled,
    @Default(false) bool isTogglingStatus,
    NotificationsFailure? failure,
    NotificationsFeedback? feedback,
  }) = _NotificationsState;

  int get unreadCount => notifications.where((n) => !n.isRead).length;

  List<NotificationEntity> get filteredNotifications {
    if (selectedFilterIndex == 1) {
      return notifications.where((n) => !n.isRead).toList();
    }
    return notifications;
  }
}
