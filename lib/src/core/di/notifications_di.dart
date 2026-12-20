import 'package:get_it/get_it.dart';
import 'package:m_kemet/src/features/notifications/data/datasources/notifications_remote_data_source.dart';
import 'package:m_kemet/src/features/notifications/data/repositories/notifications_repository_impl.dart';
import 'package:m_kemet/src/features/notifications/domain/repositories/notifications_repository.dart';
import 'package:m_kemet/src/features/notifications/domain/usecases/delete_all_notifications_usecase.dart';
import 'package:m_kemet/src/features/notifications/domain/usecases/delete_notification_usecase.dart';
import 'package:m_kemet/src/features/notifications/domain/usecases/get_notification_status_usecase.dart';
import 'package:m_kemet/src/features/notifications/domain/usecases/get_notifications_usecase.dart';
import 'package:m_kemet/src/features/notifications/domain/usecases/mark_all_notifications_as_read_usecase.dart';
import 'package:m_kemet/src/features/notifications/domain/usecases/mark_notification_as_read_usecase.dart';
import 'package:m_kemet/src/features/notifications/domain/usecases/set_notification_status_usecase.dart';
import 'package:m_kemet/src/features/notifications/presentation/bloc/notifications_bloc.dart';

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
    ..registerLazySingleton(
      () => NotificationsBloc(
        getNotificationsUseCase: sl(),
        markNotificationAsReadUseCase: sl(),
        markAllNotificationsAsReadUseCase: sl(),
        deleteNotificationUseCase: sl(),
        deleteAllNotificationsUseCase: sl(),
        getNotificationStatusUseCase: sl(),
        setNotificationStatusUseCase: sl(),
      ),
    );
}
