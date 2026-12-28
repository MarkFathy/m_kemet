import 'package:fpdart/fpdart.dart';
import 'package:m_kemet/features/notifications/domain/entities/shared/notifications_failure.dart';
import 'package:m_kemet/features/notifications/domain/repositories/notifications_repository.dart';

class MarkNotificationAsReadUseCase {
  final NotificationsRepository repository;

  const MarkNotificationAsReadUseCase(this.repository);

  Future<Either<NotificationsFailure, void>> call(String notificationId) =>
      repository.markAsRead(notificationId);
}
