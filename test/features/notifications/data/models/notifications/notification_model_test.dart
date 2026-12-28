import 'package:flutter_test/flutter_test.dart';
import 'package:m_kemet/features/notifications/data/models/notifications/notification_model.dart';

void main() {
  group('NotificationModel', () {
    test('parses Laravel nested data payload, read_at, and inferred type', () {
      final model = NotificationModel.fromJson({
        'id': 101,
        'read_at': '2026-01-01T10:00:00Z',
        'created_at': DateTime.now()
            .subtract(const Duration(minutes: 5))
            .toIso8601String(),
        'data': {
          'title': 'طلب تواصل جديد',
          'message': 'شركة ترغب في التواصل معك',
          'action_route': '/requests',
        },
      });

      final entity = model.toEntity();
      expect(entity.id, '101');
      expect(entity.title, 'طلب تواصل جديد');
      expect(entity.body, 'شركة ترغب في التواصل معك');
      expect(entity.isRead, isTrue);
      expect(entity.type, 'request');
      expect(entity.actionRoute, '/requests');
      expect(NotificationModel.fromEntity(entity).toEntity(), entity);

      final json = model.toJson();
      expect(json['id'], '101');
      expect(json['is_read'], isTrue);
    });

    test('infers approval, status, security, and tip types accurately', () {
      expect(
        NotificationModel.fromJson({'id': '1', 'title': 'تم اعتماد حسابك'}).type,
        'approval',
      );
      expect(
        NotificationModel.fromJson({'id': '2', 'title': 'تم رفض الملف'}).type,
        'status',
      );
      expect(
        NotificationModel.fromJson({'id': '3', 'title': 'تغيير كلمة المرور'})
            .type,
        'security',
      );
      expect(
        NotificationModel.fromJson({'id': '4', 'title': 'نصيحة اليوم'}).type,
        'tip',
      );
    });
  });
}
