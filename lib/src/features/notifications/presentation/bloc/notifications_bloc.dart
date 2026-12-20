import 'dart:async';

import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:m_kemet/src/core/error/exceptions.dart';
import 'package:m_kemet/src/core/services/notification_service.dart';
import 'package:m_kemet/src/core/storage/cache_service.dart';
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
    on<NotificationsLocalRemoved>(_onLocalRemoved);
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
    final localVal = CacheStorage.read(
      NotificationService.notificationSettingKey,
    );
    final hasLocalPreference = localVal is bool;

    if (hasLocalPreference) {
      emit(state.copyWith(notificationsEnabled: localVal));
    }

    final result = await getNotificationStatusUseCase();
    if (isClosed) return;

    await result.fold((_) async {}, (backendEnabled) async {
      final currentLocal = CacheStorage.read(
        NotificationService.notificationSettingKey,
      );
      if (currentLocal is! bool) {
        // No local preference yet on this device: adopt backend value instead
        // of overwriting a user's opt-out with true.
        await CacheStorage.write(
          NotificationService.notificationSettingKey,
          backendEnabled,
        );
        if (!isClosed) {
          emit(state.copyWith(notificationsEnabled: backendEnabled));
        }
        return;
      }

      emit(state.copyWith(notificationsEnabled: currentLocal));
      if (currentLocal != backendEnabled) {
        unawaited(setNotificationStatusUseCase(currentLocal));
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
    final previous = state.notifications;
    final updated = previous.map((n) {
      if (n.id == event.id && !n.isRead) return n.copyWith(isRead: true);
      return n;
    }).toList();
    emit(state.copyWith(notifications: updated, errorMessage: null));
    final result = await markNotificationAsReadUseCase(event.id);
    if (isClosed) return;
    result.fold(
      (failure) => emit(
        state.copyWith(
          notifications: previous,
          errorMessage: failure.serverException.message,
        ),
      ),
      (_) {},
    );
  }

  Future<void> _onMarkAllReadRequested(
    NotificationsMarkAllReadRequested event,
    Emitter<NotificationsState> emit,
  ) async {
    if (isClosed) return;
    final previous = state.notifications;
    final updated = previous.map((n) => n.copyWith(isRead: true)).toList();
    emit(
      state.copyWith(
        notifications: updated,
        errorMessage: null,
        successMessage: null,
      ),
    );
    final result = await markAllNotificationsAsReadUseCase();
    if (isClosed) return;
    result.fold(
      (failure) => emit(
        state.copyWith(
          notifications: previous,
          errorMessage: failure.serverException.message,
          successMessage: null,
        ),
      ),
      (_) => emit(
        state.copyWith(
          errorMessage: null,
          successMessage: S.current.notificationsMarkAllSuccess,
        ),
      ),
    );
  }

  void _onLocalRemoved(
    NotificationsLocalRemoved event,
    Emitter<NotificationsState> emit,
  ) {
    if (isClosed) return;
    final updated = List<NotificationEntity>.from(state.notifications)
      ..removeWhere((n) => n.id == event.id);
    emit(state.copyWith(notifications: updated));
  }

  Future<void> _onDeleteRequested(
    NotificationsDeleteRequested event,
    Emitter<NotificationsState> emit,
  ) async {
    if (isClosed) return;
    final previous = state.notifications;
    final updated = List<NotificationEntity>.from(previous)
      ..removeWhere((n) => n.id == event.id);
    emit(state.copyWith(notifications: updated, errorMessage: null));
    final result = await deleteNotificationUseCase(event.id);
    if (isClosed) return;
    result.fold(
      (failure) => emit(
        state.copyWith(
          notifications: previous,
          errorMessage: failure.serverException.message,
        ),
      ),
      (_) {},
    );
  }

  void _onRestoreRequested(
    NotificationsRestoreRequested event,
    Emitter<NotificationsState> emit,
  ) {
    if (isClosed) return;
    final updated = List<NotificationEntity>.from(state.notifications);
    if (updated.any((n) => n.id == event.item.id)) return;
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
    final previous = state.notifications;
    emit(
      state.copyWith(
        notifications: const [],
        errorMessage: null,
        successMessage: null,
      ),
    );
    final result = await deleteAllNotificationsUseCase();
    if (isClosed) return;
    result.fold(
      (failure) => emit(
        state.copyWith(
          notifications: previous,
          errorMessage: failure.serverException.message,
          successMessage: null,
        ),
      ),
      (_) => emit(
        state.copyWith(
          errorMessage: null,
          successMessage: S.current.notificationsDeleteAllSuccess,
        ),
      ),
    );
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
