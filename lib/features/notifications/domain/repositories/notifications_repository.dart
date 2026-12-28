import 'package:fpdart/fpdart.dart';
import 'package:m_kemet/core/network/request_cancellation.dart';
import 'package:m_kemet/features/notifications/domain/entities/notifications/notification_entity.dart';
import 'package:m_kemet/features/notifications/domain/entities/shared/notifications_failure.dart';

abstract interface class NotificationsRepository {
  Future<Either<NotificationsFailure, List<NotificationEntity>>>
  getNotifications({RequestCancellation? cancellation});
  Future<Either<NotificationsFailure, void>> markAsRead(String notificationId);
  Future<Either<NotificationsFailure, void>> markAllAsRead();
  Future<Either<NotificationsFailure, void>> deleteNotification(
    String notificationId,
  );
  Future<Either<NotificationsFailure, void>> deleteAllNotifications();
  Future<Either<NotificationsFailure, bool>> getNotificationStatus();
  Future<Either<NotificationsFailure, bool>> setNotificationStatus(bool enable);
}
