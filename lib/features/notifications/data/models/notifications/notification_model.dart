import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:m_kemet/features/notifications/domain/entities/notifications/notification_entity.dart';

part 'notification_model.freezed.dart';

@Freezed(toJson: false, fromJson: false)
abstract class NotificationModel with _$NotificationModel {
  const NotificationModel._();

  const factory NotificationModel({
    required String id,
    required String title,
    required String body,
    required DateTime createdAt,
    required bool isRead,
    String? actionRoute,
    String? type,
  }) = _NotificationModel;

  factory NotificationModel.fromJson(Map<String, dynamic> json) {
    final id = (json['id'] ?? json['_id'] ?? '').toString();
    final data = json['data'] is Map<String, dynamic>
        ? json['data'] as Map<String, dynamic>
        : <String, dynamic>{};

    final title =
        (json['title'] ??
                data['title'] ??
                json['subject'] ??
                data['subject'] ??
                '')
            .toString();

    final body =
        (json['body'] ??
                json['message'] ??
                data['message'] ??
                data['body'] ??
                json['content'] ??
                data['content'] ??
                '')
            .toString();

    final bool isRead;
    if (json['read_at'] != null || data['read_at'] != null) {
      isRead = true;
    } else if (json['is_read'] != null) {
      isRead =
          json['is_read'] == true ||
          json['is_read'] == 1 ||
          json['is_read'] == '1';
    } else if (data['is_read'] != null) {
      isRead =
          data['is_read'] == true ||
          data['is_read'] == 1 ||
          data['is_read'] == '1';
    } else {
      isRead = false;
    }

    final rawDate = json['created_at'] ?? data['created_at'];
    var createdAt = DateTime.now();
    if (rawDate != null) {
      createdAt =
          DateTime.tryParse(rawDate.toString())?.toLocal() ?? DateTime.now();
    }

    final type = (json['type'] ?? data['type'] ?? _inferType(title, body))
        ?.toString();

    final actionRoute =
        (json['action_route'] ??
                data['action_route'] ??
                json['route'] ??
                data['route'])
            ?.toString();

    return NotificationModel(
      id: id,
      title: title,
      body: body,
      createdAt: createdAt,
      isRead: isRead,
      actionRoute: actionRoute,
      type: type,
    );
  }

  factory NotificationModel.fromEntity(NotificationEntity entity) =>
      NotificationModel(
        id: entity.id,
        title: entity.title,
        body: entity.body,
        createdAt: entity.createdAt,
        isRead: entity.isRead,
        actionRoute: entity.actionRoute,
        type: entity.type,
      );

  NotificationEntity toEntity() => NotificationEntity(
    id: id,
    title: title,
    body: body,
    createdAt: createdAt,
    isRead: isRead,
    actionRoute: actionRoute,
    type: type,
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'body': body,
    'created_at': createdAt.toIso8601String(),
    'is_read': isRead,
    'action_route': actionRoute,
    'type': type,
  };

  static String _inferType(String title, String body) {
    final text = '$title $body'.toLowerCase();
    if (text.contains('طلب') ||
        text.contains('تواصل') ||
        text.contains('request') ||
        text.contains('interview')) {
      return 'request';
    }
    if (text.contains('اعتماد') ||
        text.contains('تفعيل') ||
        text.contains('موافقة') ||
        text.contains('approved')) {
      return 'approval';
    }
    if (text.contains('حالة') ||
        text.contains('رفض') ||
        text.contains('status') ||
        text.contains('rejected')) {
      return 'status';
    }
    if (text.contains('أمان') ||
        text.contains('دخول') ||
        text.contains('كلمة المرور') ||
        text.contains('security')) {
      return 'security';
    }
    return 'tip';
  }
}
