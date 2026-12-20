import 'package:dio/dio.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:m_kemet/src/core/error/exceptions.dart';
import 'package:m_kemet/src/core/error/failure.dart';
import 'package:m_kemet/src/core/storage/cache_service.dart';
import 'package:m_kemet/src/features/notifications/domain/entities/notification_entity.dart';
import 'package:m_kemet/src/features/notifications/domain/repositories/notifications_repository.dart';
import 'package:m_kemet/src/features/notifications/domain/usecases/delete_all_notifications_usecase.dart';
import 'package:m_kemet/src/features/notifications/domain/usecases/delete_notification_usecase.dart';
import 'package:m_kemet/src/features/notifications/domain/usecases/get_notification_status_usecase.dart';
import 'package:m_kemet/src/features/notifications/domain/usecases/get_notifications_usecase.dart';
import 'package:m_kemet/src/features/notifications/domain/usecases/mark_all_notifications_as_read_usecase.dart';
import 'package:m_kemet/src/features/notifications/domain/usecases/mark_notification_as_read_usecase.dart';
import 'package:m_kemet/src/features/notifications/domain/usecases/set_notification_status_usecase.dart';
import 'package:m_kemet/src/features/notifications/presentation/bloc/notifications_bloc.dart';
import 'package:m_kemet/src/features/notifications/presentation/bloc/notifications_event.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _FakeNotificationsRepository implements NotificationsRepository {
  bool backendStatus = true;
  final List<bool> setStatusCalls = [];
  bool failMarkAll = false;
  bool failDelete = false;
  bool failDeleteAll = false;
  List<NotificationEntity> items = const [];

  @override
  Future<Either<Failure, List<NotificationEntity>>> getNotifications({
    CancelToken? cancelToken,
  }) async => Right(items);

  @override
  Future<Either<Failure, bool>> getNotificationStatus() async =>
      Right(backendStatus);

  @override
  Future<Either<Failure, bool>> setNotificationStatus(bool enable) async {
    setStatusCalls.add(enable);
    return Right(enable);
  }

  @override
  Future<Either<Failure, void>> markAsRead(String id) async =>
      const Right(null);

  @override
  Future<Either<Failure, void>> markAllAsRead() async => failMarkAll
      ? const Left(ServerFailure(ServerException(500, 'Mark all failed', null)))
      : const Right(null);

  @override
  Future<Either<Failure, void>> deleteNotification(String id) async =>
      failDelete
          ? const Left(
              ServerFailure(ServerException(500, 'Delete failed', null)),
            )
          : const Right(null);

  @override
  Future<Either<Failure, void>> deleteAllNotifications() async => failDeleteAll
      ? const Left(
          ServerFailure(ServerException(500, 'Delete all failed', null)),
        )
      : const Right(null);
}

void main() {
  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    await S.load(const Locale('en'));
    SharedPreferences.setMockInitialValues({});
    await CacheStorage.init();
  });

  setUp(() async {
    await CacheStorage.deleteAll();
  });

  final sample = NotificationEntity(
    id: 'n1',
    title: 'Hello',
    body: 'World',
    createdAt: DateTime(2026),
    isRead: false,
    timeAgo: '1m',
    type: 'status',
  );

  NotificationsBloc buildBloc(_FakeNotificationsRepository repo) =>
      NotificationsBloc(
        getNotificationsUseCase: GetNotificationsUseCase(repo),
        getNotificationStatusUseCase: GetNotificationStatusUseCase(repo),
        setNotificationStatusUseCase: SetNotificationStatusUseCase(repo),
        markNotificationAsReadUseCase: MarkNotificationAsReadUseCase(repo),
        markAllNotificationsAsReadUseCase: MarkAllNotificationsAsReadUseCase(
          repo,
        ),
        deleteNotificationUseCase: DeleteNotificationUseCase(repo),
        deleteAllNotificationsUseCase: DeleteAllNotificationsUseCase(repo),
      );

  test(
    'loadNotificationStatus with empty local cache adopts backend false without overwriting server',
    () async {
      final repo = _FakeNotificationsRepository()..backendStatus = false;
      final bloc = buildBloc(repo)..add(const NotificationsStatusLoadRequested());
      await Future<void>.delayed(const Duration(milliseconds: 20));

      expect(bloc.state.notificationsEnabled, isFalse);
      expect(repo.setStatusCalls, isEmpty);
      await bloc.close();
    },
  );

  test(
    'deleteAll rolls back notifications and emits errorMessage on API failure',
    () async {
      final repo = _FakeNotificationsRepository()
        ..items = [sample]
        ..failDeleteAll = true;
      final bloc = buildBloc(repo)..add(const NotificationsListRequested());
      await Future<void>.delayed(Duration.zero);
      bloc.add(const NotificationsDeleteAllRequested());
      await Future<void>.delayed(Duration.zero);

      expect(bloc.state.notifications, [sample]);
      expect(bloc.state.errorMessage, 'Delete all failed');
      expect(bloc.state.successMessage, isNull);
      await bloc.close();
    },
  );

  test(
    'markAllRead rolls back read flags and emits errorMessage on API failure',
    () async {
      final repo = _FakeNotificationsRepository()
        ..items = [sample]
        ..failMarkAll = true;
      final bloc = buildBloc(repo)..add(const NotificationsListRequested());
      await Future<void>.delayed(Duration.zero);
      bloc.add(const NotificationsMarkAllReadRequested());
      await Future<void>.delayed(Duration.zero);

      expect(bloc.state.notifications.single.isRead, isFalse);
      expect(bloc.state.errorMessage, 'Mark all failed');
      expect(bloc.state.successMessage, isNull);
      await bloc.close();
    },
  );

  test(
    'deleteNotification rolls back notification and emits errorMessage on API failure',
    () async {
      final repo = _FakeNotificationsRepository()
        ..items = [sample]
        ..failDelete = true;
      final bloc = buildBloc(repo)..add(const NotificationsListRequested());
      await Future<void>.delayed(Duration.zero);
      bloc.add(const NotificationsDeleteRequested('n1'));
      await Future<void>.delayed(Duration.zero);

      expect(bloc.state.notifications, [sample]);
      expect(bloc.state.errorMessage, 'Delete failed');
      await bloc.close();
    },
  );
}
