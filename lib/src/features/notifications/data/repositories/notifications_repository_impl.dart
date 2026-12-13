import 'package:dio/dio.dart';
import 'package:fpdart/fpdart.dart';
import 'package:m_kemet/src/core/error/failure.dart';
import 'package:m_kemet/src/core/network/api_call_helper.dart';
import 'package:m_kemet/src/features/notifications/data/datasources/notifications_remote_data_source.dart';
import 'package:m_kemet/src/features/notifications/domain/entities/notification_entity.dart';
import 'package:m_kemet/src/features/notifications/domain/repositories/notifications_repository.dart';

class NotificationsRepositoryImpl implements NotificationsRepository {
  final NotificationsRemoteDataSource remoteDataSource;

  NotificationsRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, List<NotificationEntity>>> getNotifications({
    CancelToken? cancelToken,
  }) => safeApiCall(
    () => remoteDataSource.getNotifications(cancelToken: cancelToken),
    fallbackMessage: 'فشل جلب الإشعارات',
  );

  @override
  Future<Either<Failure, void>> markAsRead(String notificationId) =>
      safeApiCall(
        () => remoteDataSource.markAsRead(notificationId),
        fallbackMessage: 'فشل تحديد الإشعار كمقروء',
      );

  @override
  Future<Either<Failure, void>> markAllAsRead() => safeApiCall(
    remoteDataSource.markAllAsRead,
    fallbackMessage: 'فشل تحديد جميع الإشعارات كمقروءة',
  );

  @override
  Future<Either<Failure, void>> deleteNotification(String notificationId) =>
      safeApiCall(
        () => remoteDataSource.deleteNotification(notificationId),
        fallbackMessage: 'فشل حذف الإشعار',
      );

  @override
  Future<Either<Failure, void>> deleteAllNotifications() => safeApiCall(
    remoteDataSource.deleteAllNotifications,
    fallbackMessage: 'فشل حذف جميع الإشعارات',
  );

  @override
  Future<Either<Failure, bool>> getNotificationStatus() => safeApiCall(
    remoteDataSource.getNotificationStatus,
    fallbackMessage: 'فشل جلب حالة الإشعارات',
  );

  @override
  Future<Either<Failure, bool>> setNotificationStatus(bool enable) =>
      safeApiCall(
        () => enable
            ? remoteDataSource.turnOnNotifications()
            : remoteDataSource.turnOffNotifications(),
        fallbackMessage: 'فشل تغيير حالة الإشعارات',
      );
}
