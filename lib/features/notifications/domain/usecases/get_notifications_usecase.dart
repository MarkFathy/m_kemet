import 'package:dio/dio.dart';
import 'package:fpdart/fpdart.dart';
import 'package:m_kemet/core/error/failure.dart';
import 'package:m_kemet/features/notifications/domain/entities/notification_entity.dart';
import 'package:m_kemet/features/notifications/domain/repositories/notifications_repository.dart';

class GetNotificationsUseCase {
  final NotificationsRepository repository;

  GetNotificationsUseCase(this.repository);

  Future<Either<Failure, List<NotificationEntity>>> call({
    CancelToken? cancelToken,
  }) => repository.getNotifications(cancelToken: cancelToken);
}
