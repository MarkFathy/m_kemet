import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:m_kemet/src/features/notifications/domain/entities/notification_entity.dart';

part 'notifications_state.freezed.dart';

enum NotificationListStatus { initial, loading, success, failure }

@freezed
abstract class NotificationsState with _$NotificationsState {
  const NotificationsState._();

  const factory NotificationsState({
    @Default(NotificationListStatus.initial) NotificationListStatus status,
    @Default(<NotificationEntity>[]) List<NotificationEntity> notifications,
    @Default(0) int selectedFilterIndex, // 0: All, 1: Unread
    @Default(true) bool notificationsEnabled,
    @Default(false) bool isTogglingStatus,
    String? errorMessage,
    String? successMessage,
  }) = _NotificationsState;

  int get unreadCount => notifications.where((n) => !n.isRead).length;

  List<NotificationEntity> get filteredNotifications {
    if (selectedFilterIndex == 1) {
      return notifications.where((n) => !n.isRead).toList();
    }
    return notifications;
  }
}
