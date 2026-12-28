import 'package:fpdart/fpdart.dart';
import 'package:m_kemet/features/notifications/domain/entities/shared/notifications_failure.dart';
import 'package:m_kemet/features/notifications/domain/repositories/notifications_repository.dart';

class SetNotificationStatusUseCase {
  final NotificationsRepository repository;

  const SetNotificationStatusUseCase(this.repository);

  Future<Either<NotificationsFailure, bool>> call(bool enable) =>
      repository.setNotificationStatus(enable);
}
