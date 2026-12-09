import 'dart:async';

import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:m_kemet/src/core/error/exceptions.dart';
import 'package:m_kemet/src/core/helpers/cache_service.dart';
import 'package:m_kemet/src/core/services/notification_service.dart';
import 'package:m_kemet/src/features/notifications/domain/entities/notification_entity.dart';
import 'package:m_kemet/src/features/notifications/domain/usecases/delete_all_notifications_usecase.dart';
import 'package:m_kemet/src/features/notifications/domain/usecases/delete_notification_usecase.dart';
import 'package:m_kemet/src/features/notifications/domain/usecases/get_notification_status_usecase.dart';
import 'package:m_kemet/src/features/notifications/domain/usecases/get_notifications_usecase.dart';
import 'package:m_kemet/src/features/notifications/domain/usecases/mark_all_notifications_as_read_usecase.dart';
import 'package:m_kemet/src/features/notifications/domain/usecases/mark_notification_as_read_usecase.dart';
import 'package:m_kemet/src/features/notifications/domain/usecases/set_notification_status_usecase.dart';
import 'package:m_kemet/src/features/notifications/presentation/bloc/notifications_event.dart';
import 'package:m_kemet/src/features/notifications/presentation/bloc/notifications_state.dart';

class NotificationsBloc extends Bloc<NotificationsEvent, NotificationsState> {
  NotificationsBloc({
    required this.getNotificationsUseCase,
    required this.markNotificationAsReadUseCase,
    required this.markAllNotificationsAsReadUseCase,
    required this.deleteNotificationUseCase,
    required this.deleteAllNotificationsUseCase,
    required this.getNotificationStatusUseCase,
    required this.setNotificationStatusUseCase,
  }) : super(
         NotificationsState(
           notificationsEnabled: NotificationService().isNotificationsEnabled(),
         ),
       ) {
    on<NotificationsListRequested>(_onListRequested);
    on<NotificationsStatusLoadRequested>(_onStatusLoadRequested);
    on<NotificationsStatusToggleRequested>(
      _onStatusToggleRequested,
      transformer: droppable(),
    );
    on<NotificationsFilterChanged>(_onFilterChanged);
    on<NotificationsMarkReadRequested>(_onMarkReadRequested);
    on<NotificationsMarkAllReadRequested>(_onMarkAllReadRequested);
    on<NotificationsDeleteRequested>(_onDeleteRequested);
    on<NotificationsRestoreRequested>(_onRestoreRequested);
    on<NotificationsDeleteAllRequested>(_onDeleteAllRequested);
    on<NotificationsSessionReset>(_onSessionReset);
  }

  final GetNotificationsUseCase getNotificationsUseCase;
  final MarkNotificationAsReadUseCase markNotificationAsReadUseCase;
  final MarkAllNotificationsAsReadUseCase markAllNotificationsAsReadUseCase;
  final DeleteNotificationUseCase deleteNotificationUseCase;
  final DeleteAllNotificationsUseCase deleteAllNotificationsUseCase;
  final GetNotificationStatusUseCase getNotificationStatusUseCase;
  final SetNotificationStatusUseCase setNotificationStatusUseCase;

  bool _statusLoaded = false;
  CancelToken? _listCancelToken;

  // ─── Public facades ──────────────────────────────────────────────────────

  /// Awaitable so `RefreshIndicator.onRefresh` can complete when data arrives.
  /// Never throws when the bloc was closed before the list finished loading.
  Future<void> loadNotifications() {
    if (isClosed) return Future<void>.value();
    final completer = Completer<void>();
    add(NotificationsListRequested(completion: completer));
    return completer.future;
  }

  /// Safe to call from `build`: only dispatches the first time.
  void loadNotificationStatus({bool force = false}) {
    if (_statusLoaded && !force) return;
    _statusLoaded = true;
    add(const NotificationsStatusLoadRequested());
  }

  void toggleNotificationStatus(bool enable) =>
      add(NotificationsStatusToggleRequested(enable));

  // ─── Handlers ────────────────────────────────────────────────────────────

  Future<void> _onListRequested(
    NotificationsListRequested event,
    Emitter<NotificationsState> emit,
  ) async {
    try {
      if (isClosed) return;
      _listCancelToken?.cancel('superseded');
      final cancelToken = _listCancelToken = CancelToken();

      emit(state.copyWith(status: NotificationListStatus.loading));

      final result = await getNotificationsUseCase(cancelToken: cancelToken);
      if (isClosed || cancelToken != _listCancelToken) return;

      var cancelled = false;
      result.fold(
        (failure) {
          if (failure.serverException is CancelledException) {
            cancelled = true;
            return;
          }
          emit(
            state.copyWith(
              status: NotificationListStatus.failure,
              errorMessage: failure.serverException.message,
            ),
          );
        },
        (notifications) => emit(
          state.copyWith(
            status: NotificationListStatus.success,
            notifications: notifications,
            errorMessage: null,
          ),
        ),
      );

      if (!cancelled) add(const NotificationsStatusLoadRequested());
    } finally {
      final completer = event.completion;
      if (completer != null && !completer.isCompleted) completer.complete();
    }
  }

  Future<void> _onStatusLoadRequested(
    NotificationsStatusLoadRequested event,
    Emitter<NotificationsState> emit,
  ) async {
    if (isClosed) return;
    // Local preference: unless explicitly disabled, default to ENABLED.
    final localVal = CacheStorage.read(
      NotificationService.notificationSettingKey,
    );
    final isExplicitlyDisabled = localVal == false;

    if (isExplicitlyDisabled) {
      emit(state.copyWith(notificationsEnabled: false));
    } else {
      emit(state.copyWith(notificationsEnabled: true));
      if (localVal == null) {
        await CacheStorage.write(
          NotificationService.notificationSettingKey,
          true,
        );
      }
    }

    final result = await getNotificationStatusUseCase();
    if (isClosed) return;

    result.fold((_) {}, (backendEnabled) {
      final currentLocal = CacheStorage.read(
        NotificationService.notificationSettingKey,
      );
      if (currentLocal == false) {
        emit(state.copyWith(notificationsEnabled: false));
        if (backendEnabled) {
          unawaited(setNotificationStatusUseCase(false));
        }
      } else {
        emit(state.copyWith(notificationsEnabled: true));
        if (!backendEnabled) {
          unawaited(setNotificationStatusUseCase(true));
        }
      }
    });
  }

  Future<void> _onStatusToggleRequested(
    NotificationsStatusToggleRequested event,
    Emitter<NotificationsState> emit,
  ) async {
    final enable = event.enable;
    final previous = state.notificationsEnabled;

    await NotificationService().setNotificationsEnabled(enable: enable);
    if (isClosed) return;

    emit(
      state.copyWith(
        notificationsEnabled: enable,
        isTogglingStatus: true,
        errorMessage: null,
      ),
    );

    final result = await setNotificationStatusUseCase(enable);
    if (isClosed) return;

    result.fold(
      (failure) {
        unawaited(
          NotificationService().setNotificationsEnabled(enable: previous),
        );
        emit(
          state.copyWith(
            notificationsEnabled: previous,
            isTogglingStatus: false,
            errorMessage: failure.serverException.message,
          ),
        );
      },
      (newStatus) => emit(
        state.copyWith(
          notificationsEnabled: newStatus,
          isTogglingStatus: false,
        ),
      ),
    );
  }

  void _onFilterChanged(
    NotificationsFilterChanged event,
    Emitter<NotificationsState> emit,
  ) {
    if (isClosed) return;
    emit(state.copyWith(selectedFilterIndex: event.index));
  }

  Future<void> _onMarkReadRequested(
    NotificationsMarkReadRequested event,
    Emitter<NotificationsState> emit,
  ) async {
    if (isClosed) return;
    final updated = state.notifications.map((n) {
      if (n.id == event.id && !n.isRead) return n.copyWith(isRead: true);
      return n;
    }).toList();
    emit(state.copyWith(notifications: updated));
    await markNotificationAsReadUseCase(event.id);
  }

  Future<void> _onMarkAllReadRequested(
    NotificationsMarkAllReadRequested event,
    Emitter<NotificationsState> emit,
  ) async {
    if (isClosed) return;
    final updated = state.notifications
        .map((n) => n.copyWith(isRead: true))
        .toList();
    emit(
      state.copyWith(
        notifications: updated,
        successMessage: S.current.notificationsMarkAllSuccess,
      ),
    );
    await markAllNotificationsAsReadUseCase();
  }

  Future<void> _onDeleteRequested(
    NotificationsDeleteRequested event,
    Emitter<NotificationsState> emit,
  ) async {
    if (isClosed) return;
    final updated = List<NotificationEntity>.from(state.notifications)
      ..removeWhere((n) => n.id == event.id);
    emit(state.copyWith(notifications: updated));
    await deleteNotificationUseCase(event.id);
  }

  void _onRestoreRequested(
    NotificationsRestoreRequested event,
    Emitter<NotificationsState> emit,
  ) {
    if (isClosed) return;
    final updated = List<NotificationEntity>.from(state.notifications);
    if (event.index >= 0 && event.index <= updated.length) {
      updated.insert(event.index, event.item);
    } else {
      updated.add(event.item);
    }
    emit(state.copyWith(notifications: updated));
  }

  Future<void> _onDeleteAllRequested(
    NotificationsDeleteAllRequested event,
    Emitter<NotificationsState> emit,
  ) async {
    if (isClosed) return;
    emit(
      state.copyWith(
        notifications: const [],
        successMessage: S.current.notificationsDeleteAllSuccess,
      ),
    );
    await deleteAllNotificationsUseCase();
  }

  void _onSessionReset(
    NotificationsSessionReset event,
    Emitter<NotificationsState> emit,
  ) {
    if (isClosed) return;
    _statusLoaded = false;
    _listCancelToken?.cancel('session reset');
    _listCancelToken = null;
    emit(
      NotificationsState(
        notificationsEnabled: NotificationService().isNotificationsEnabled(),
      ),
    );
  }

  @override
  Future<void> close() {
    _listCancelToken?.cancel('bloc closed');
    return super.close();
  }
}
