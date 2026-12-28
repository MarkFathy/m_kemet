import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:m_kemet/core/network/request_cancellation.dart';
import 'package:m_kemet/core/services/cache_service.dart';
import 'package:m_kemet/features/notifications/domain/entities/notifications/notification_entity.dart';
import 'package:m_kemet/features/notifications/domain/entities/shared/notifications_failure.dart';
import 'package:m_kemet/features/notifications/domain/repositories/notifications_repository.dart';
import 'package:m_kemet/features/notifications/domain/usecases/notifications/delete_all_notifications_usecase.dart';
import 'package:m_kemet/features/notifications/domain/usecases/notifications/delete_notification_usecase.dart';
import 'package:m_kemet/features/notifications/domain/usecases/notifications/get_notifications_usecase.dart';
import 'package:m_kemet/features/notifications/domain/usecases/notifications/mark_all_notifications_as_read_usecase.dart';
import 'package:m_kemet/features/notifications/domain/usecases/notifications/mark_notification_as_read_usecase.dart';
import 'package:m_kemet/features/notifications/domain/usecases/settings/get_notification_status_usecase.dart';
import 'package:m_kemet/features/notifications/domain/usecases/settings/set_notification_status_usecase.dart';
import 'package:m_kemet/features/notifications/presentation/notifications/bloc/notifications_bloc.dart';
import 'package:m_kemet/features/notifications/presentation/notifications/bloc/notifications_event.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _FakeNotificationsRepository implements NotificationsRepository {
  bool backendStatus = true;
  final List<bool> setStatusCalls = [];
  bool failMarkAll = false;
  bool failDelete = false;
  bool failDeleteAll = false;
  List<NotificationEntity> items = const [];

  @override
  Future<Either<NotificationsFailure, List<NotificationEntity>>>
  getNotifications({RequestCancellation? cancellation}) async => Right(items);

  @override
  Future<Either<NotificationsFailure, bool>> getNotificationStatus() async =>
      Right(backendStatus);

  @override
  Future<Either<NotificationsFailure, bool>> setNotificationStatus(
    bool enable,
  ) async {
    setStatusCalls.add(enable);
    return Right(enable);
  }

  @override
  Future<Either<NotificationsFailure, void>> markAsRead(String id) async =>
      const Right(null);

  @override
  Future<Either<NotificationsFailure, void>> markAllAsRead() async =>
      failMarkAll
      ? const Left(
          NotificationsFailure.server(
            statusCode: 500,
            backendMessage: 'Mark all failed',
          ),
        )
      : const Right(null);

  @override
  Future<Either<NotificationsFailure, void>> deleteNotification(
    String id,
  ) async => failDelete
      ? const Left(
          NotificationsFailure.server(
            statusCode: 500,
            backendMessage: 'Delete failed',
          ),
        )
      : const Right(null);

  @override
  Future<Either<NotificationsFailure, void>> deleteAllNotifications() async =>
      failDeleteAll
      ? const Left(
          NotificationsFailure.server(
            statusCode: 500,
            backendMessage: 'Delete all failed',
          ),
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
      final bloc = buildBloc(repo)
        ..add(const NotificationsEvent.statusLoadRequested());
      await Future<void>.delayed(const Duration(milliseconds: 20));

      expect(bloc.state.notificationsEnabled, isFalse);
      expect(repo.setStatusCalls, isEmpty);
      await bloc.close();
    },
  );

  test(
    'deleteAll rolls back notifications and emits typed failure on API failure',
    () async {
      final repo = _FakeNotificationsRepository()
        ..items = [sample]
        ..failDeleteAll = true;
      final bloc = buildBloc(repo)
        ..add(const NotificationsEvent.listRequested());
      await Future<void>.delayed(Duration.zero);
      bloc.add(const NotificationsEvent.deleteAllRequested());
      await Future<void>.delayed(Duration.zero);

      expect(bloc.state.notifications, [sample]);
      expect(
        bloc.state.failure,
        const NotificationsFailure.server(
          statusCode: 500,
          backendMessage: 'Delete all failed',
        ),
      );
      expect(bloc.state.feedback, isNull);
      await bloc.close();
    },
  );

  test(
    'markAllRead rolls back read flags and emits typed failure on API failure',
    () async {
      final repo = _FakeNotificationsRepository()
        ..items = [sample]
        ..failMarkAll = true;
      final bloc = buildBloc(repo)
        ..add(const NotificationsEvent.listRequested());
      await Future<void>.delayed(Duration.zero);
      bloc.add(const NotificationsEvent.markAllReadRequested());
      await Future<void>.delayed(Duration.zero);

      expect(bloc.state.notifications.single.isRead, isFalse);
      expect(
        bloc.state.failure,
        const NotificationsFailure.server(
          statusCode: 500,
          backendMessage: 'Mark all failed',
        ),
      );
      expect(bloc.state.feedback, isNull);
      await bloc.close();
    },
  );

  test(
    'deleteNotification rolls back notification and emits typed failure on API failure',
    () async {
      final repo = _FakeNotificationsRepository()
        ..items = [sample]
        ..failDelete = true;
      final bloc = buildBloc(repo)
        ..add(const NotificationsEvent.listRequested());
      await Future<void>.delayed(Duration.zero);
      bloc.add(const NotificationsEvent.deleteRequested('n1'));
      await Future<void>.delayed(Duration.zero);

      expect(bloc.state.notifications, [sample]);
      expect(
        bloc.state.failure,
        const NotificationsFailure.server(
          statusCode: 500,
          backendMessage: 'Delete failed',
        ),
      );
      await bloc.close();
    },
  );
}
