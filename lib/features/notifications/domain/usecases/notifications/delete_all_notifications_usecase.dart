import 'package:fpdart/fpdart.dart';
import 'package:m_kemet/features/notifications/domain/entities/shared/notifications_failure.dart';
import 'package:m_kemet/features/notifications/domain/repositories/notifications_repository.dart';

class DeleteAllNotificationsUseCase {
  final NotificationsRepository repository;

  const DeleteAllNotificationsUseCase(this.repository);

  Future<Either<NotificationsFailure, void>> call() =>
      repository.deleteAllNotifications();
}
