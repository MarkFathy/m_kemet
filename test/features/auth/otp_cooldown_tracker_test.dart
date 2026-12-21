import 'package:flutter_test/flutter_test.dart';
import 'package:m_kemet/features/auth/presentation/bloc/otp_cooldown_tracker.dart';

void main() {
  tearDown(OtpCooldownTracker.clearAll);

  group('OtpCooldownTracker', () {
    test('tracks remaining seconds per normalized email and bucket', () {
      final start = DateTime(2026, 1, 1, 12, 0, 0);
      OtpCooldownTracker.recordSent(
        'User@Example.com ',
        bucket: OtpCooldownTracker.registerBucket,
        seconds: 120,
        now: start,
      );

      expect(
        OtpCooldownTracker.remainingSeconds(
          'user@example.com',
          bucket: OtpCooldownTracker.registerBucket,
          now: start.add(const Duration(seconds: 30)),
        ),
        90,
      );

      expect(
        OtpCooldownTracker.remainingSeconds(
          'user@example.com',
          bucket: OtpCooldownTracker.passwordResetBucket,
          now: start.add(const Duration(seconds: 30)),
        ),
        0,
      );
    });

    test('returns 0 once cooldown expires and clears entry', () {
      final start = DateTime(2026, 1, 1, 12, 0, 0);
      OtpCooldownTracker.recordSent('a@b.com', seconds: 60, now: start);

      expect(
        OtpCooldownTracker.remainingSeconds(
          'a@b.com',
          now: start.add(const Duration(seconds: 60)),
        ),
        0,
      );
    });

    test('ignores empty email or non-positive seconds and supports clear', () {
      final now = DateTime(2026, 1, 1, 12, 0, 0);
      OtpCooldownTracker.recordSent('', seconds: 60, now: now);
      OtpCooldownTracker.recordSent('a@b.com', seconds: 0, now: now);
      expect(OtpCooldownTracker.remainingSeconds('', now: now), 0);
      expect(OtpCooldownTracker.remainingSeconds('a@b.com', now: now), 0);

      OtpCooldownTracker.recordSent('a@b.com', seconds: 60, now: now);
      OtpCooldownTracker.clear('a@b.com');
      expect(OtpCooldownTracker.remainingSeconds('a@b.com', now: now), 0);
    });
  });
}
