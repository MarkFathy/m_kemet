import 'package:fpdart/fpdart.dart';
import 'package:m_kemet/features/notifications/domain/entities/shared/notifications_failure.dart';
import 'package:m_kemet/features/notifications/domain/repositories/notifications_repository.dart';

class MarkAllNotificationsAsReadUseCase {
  final NotificationsRepository repository;

  const MarkAllNotificationsAsReadUseCase(this.repository);

  Future<Either<NotificationsFailure, void>> call() =>
      repository.markAllAsRead();
}
