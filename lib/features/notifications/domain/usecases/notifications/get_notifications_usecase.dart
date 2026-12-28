import 'package:fpdart/fpdart.dart';
import 'package:m_kemet/core/network/request_cancellation.dart';
import 'package:m_kemet/features/notifications/domain/entities/notifications/notification_entity.dart';
import 'package:m_kemet/features/notifications/domain/entities/shared/notifications_failure.dart';
import 'package:m_kemet/features/notifications/domain/repositories/notifications_repository.dart';

class GetNotificationsUseCase {
  final NotificationsRepository repository;

  const GetNotificationsUseCase(this.repository);

  Future<Either<NotificationsFailure, List<NotificationEntity>>> call({
    RequestCancellation? cancellation,
  }) => repository.getNotifications(cancellation: cancellation);
}
