import 'dart:async';

import 'package:get_it/get_it.dart';
import 'package:m_kemet/core/services/session_manager.dart';
import 'package:m_kemet/features/notifications/data/datasources/notifications_remote_data_source.dart';
import 'package:m_kemet/features/notifications/data/repositories/notifications_repository_impl.dart';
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

NotificationsBloc? _activeNotificationsBloc;

/// Resets the shared [NotificationsBloc] only if it was already instantiated.
void resetNotificationsSessionIfActive() {
  final bloc = _activeNotificationsBloc;
  if (bloc == null) return;
  if (bloc.isClosed) {
    _activeNotificationsBloc = null;
    return;
  }
  bloc.add(const NotificationsEvent.sessionReset());
}

/// Refreshes notifications only when [NotificationsBloc] is already active
/// and the user has a cached access token. Never lazily instantiates the BLoC.
void refreshNotificationsIfActive() {
  final bloc = _activeNotificationsBloc;
  if (bloc == null) return;
  if (bloc.isClosed) {
    _activeNotificationsBloc = null;
    return;
  }
  final token = SessionManager.cachedAccessToken;
  if (token == null || token.isEmpty) return;
  unawaited(bloc.loadNotifications());
}

void registerNotificationsDependencies(GetIt sl) {
  sl
    // ─── Notifications Feature ──────────────────────────────────────────────
    ..registerLazySingleton<NotificationsRemoteDataSource>(
      () => NotificationsRemoteDataSourceImpl(sl()),
    )
    ..registerLazySingleton<NotificationsRepository>(
      () => NotificationsRepositoryImpl(remoteDataSource: sl()),
    )
    ..registerLazySingleton(() => GetNotificationsUseCase(sl()))
    ..registerLazySingleton(() => MarkNotificationAsReadUseCase(sl()))
    ..registerLazySingleton(() => MarkAllNotificationsAsReadUseCase(sl()))
    ..registerLazySingleton(() => DeleteNotificationUseCase(sl()))
    ..registerLazySingleton(() => DeleteAllNotificationsUseCase(sl()))
    ..registerLazySingleton(() => GetNotificationStatusUseCase(sl()))
    ..registerLazySingleton(() => SetNotificationStatusUseCase(sl()))
    ..registerLazySingleton<NotificationsBloc>(
      () {
        final bloc = NotificationsBloc(
          getNotificationsUseCase: sl(),
          markNotificationAsReadUseCase: sl(),
          markAllNotificationsAsReadUseCase: sl(),
          deleteNotificationUseCase: sl(),
          deleteAllNotificationsUseCase: sl(),
          getNotificationStatusUseCase: sl(),
          setNotificationStatusUseCase: sl(),
        );
        _activeNotificationsBloc = bloc;
        return bloc;
      },
      dispose: (bloc) {
        if (identical(_activeNotificationsBloc, bloc)) {
          _activeNotificationsBloc = null;
        }
        return bloc.close();
      },
    );
}
