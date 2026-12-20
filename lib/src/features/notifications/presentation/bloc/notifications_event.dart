import 'dart:async';

import 'package:m_kemet/src/features/notifications/domain/entities/notification_entity.dart';

sealed class NotificationsEvent {
  const NotificationsEvent();
}

class NotificationsListRequested extends NotificationsEvent {
  const NotificationsListRequested({this.completion});
  final Completer<void>? completion;
}

class NotificationsStatusLoadRequested extends NotificationsEvent {
  const NotificationsStatusLoadRequested();
}

class NotificationsStatusToggleRequested extends NotificationsEvent {
  const NotificationsStatusToggleRequested(this.enable);
  final bool enable;
}

class NotificationsFilterChanged extends NotificationsEvent {
  const NotificationsFilterChanged(this.index);
  final int index;
}

class NotificationsMarkReadRequested extends NotificationsEvent {
  const NotificationsMarkReadRequested(this.id);
  final String id;
}

class NotificationsMarkAllReadRequested extends NotificationsEvent {
  const NotificationsMarkAllReadRequested();
}

class NotificationsDeleteRequested extends NotificationsEvent {
  const NotificationsDeleteRequested(this.id);
  final String id;
}

class NotificationsLocalRemoved extends NotificationsEvent {
  const NotificationsLocalRemoved(this.id);
  final String id;
}

class NotificationsRestoreRequested extends NotificationsEvent {
  const NotificationsRestoreRequested(this.index, this.item);
  final int index;
  final NotificationEntity item;
}

class NotificationsDeleteAllRequested extends NotificationsEvent {
  const NotificationsDeleteAllRequested();
}

class NotificationsSessionReset extends NotificationsEvent {
  const NotificationsSessionReset();
}
