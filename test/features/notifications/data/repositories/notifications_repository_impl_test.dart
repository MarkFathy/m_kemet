import 'package:flutter_test/flutter_test.dart';
import 'package:m_kemet/core/error/exceptions.dart';
import 'package:m_kemet/features/notifications/data/datasources/notifications_remote_data_source.dart';
import 'package:m_kemet/features/notifications/data/repositories/notifications_repository_impl.dart';
import 'package:m_kemet/features/notifications/domain/entities/notification_entity.dart';
import 'package:mocktail/mocktail.dart';

class _MockRemote extends Mock implements NotificationsRemoteDataSource {}

void main() {
  late _MockRemote remote;
  late NotificationsRepositoryImpl repo;

  setUp(() {
    remote = _MockRemote();
    repo = NotificationsRepositoryImpl(remoteDataSource: remote);
  });

  group('NotificationsRepositoryImpl', () {
    test('getNotifications, markAsRead, markAllAsRead, delete actions return Right', () async {
      final item = NotificationEntity(
        id: '1',
        title: 'T',
        body: 'B',
        createdAt: DateTime(2026),
        isRead: false,
      );
      when(() => remote.getNotifications()).thenAnswer((_) async => [item]);
      when(() => remote.markAsRead('1')).thenAnswer((_) async {});
      when(() => remote.markAllAsRead()).thenAnswer((_) async {});
      when(() => remote.deleteNotification('1')).thenAnswer((_) async {});
      when(() => remote.deleteAllNotifications()).thenAnswer((_) async {});

      expect((await repo.getNotifications()).getOrElse((_) => []), [item]);
      expect((await repo.markAsRead('1')).isRight(), isTrue);
      expect((await repo.markAllAsRead()).isRight(), isTrue);
      expect((await repo.deleteNotification('1')).isRight(), isTrue);
      expect((await repo.deleteAllNotifications()).isRight(), isTrue);
    });

    test('setNotificationStatus routes true/false to turnOn/turnOff and maps errors', () async {
      when(() => remote.getNotificationStatus()).thenAnswer((_) async => true);
      when(() => remote.turnOnNotifications()).thenAnswer((_) async => true);
      when(() => remote.turnOffNotifications())
          .thenThrow(const ServerException(500, 'Fail', null));

      expect((await repo.getNotificationStatus()).getOrElse((_) => false), isTrue);
      expect((await repo.setNotificationStatus(true)).getOrElse((_) => false), isTrue);
      expect((await repo.setNotificationStatus(false)).isLeft(), isTrue);
    });
  });
}
