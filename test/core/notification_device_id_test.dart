import 'package:flutter_test/flutter_test.dart';
import 'package:m_kemet/src/core/services/notification_service.dart';

void main() {
  test('generateRandomDeviceId produces unique 32-hex kemet_ IDs', () {
    final a = NotificationService.generateRandomDeviceId();
    final b = NotificationService.generateRandomDeviceId();

    expect(a, matches(RegExp(r'^kemet_[0-9a-f]{32}$')));
    expect(b, matches(RegExp(r'^kemet_[0-9a-f]{32}$')));
    expect(a, isNot(equals(b)));
  });
}
