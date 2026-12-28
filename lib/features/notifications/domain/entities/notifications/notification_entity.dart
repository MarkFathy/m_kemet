import 'package:freezed_annotation/freezed_annotation.dart';

part 'notification_entity.freezed.dart';

/// Represents an in-app notification entity.
@Freezed(toJson: false, fromJson: false)
abstract class NotificationEntity with _$NotificationEntity {
  const factory NotificationEntity({
    required String id,
    required String title,
    required String body,
    required DateTime createdAt,
    required bool isRead,
    String? actionRoute,
    String? type, // 'request', 'approval', 'status', 'security', 'tip'
    String? timeAgo,
  }) = _NotificationEntity;
}
