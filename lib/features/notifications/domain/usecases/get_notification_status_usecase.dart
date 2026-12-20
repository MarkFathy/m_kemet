import 'package:fpdart/fpdart.dart';
import 'package:m_kemet/core/error/failure.dart';
import 'package:m_kemet/features/notifications/domain/repositories/notifications_repository.dart';

class GetNotificationStatusUseCase {
  final NotificationsRepository repository;

  GetNotificationStatusUseCase(this.repository);

  Future<Either<Failure, bool>> call() => repository.getNotificationStatus();
}
