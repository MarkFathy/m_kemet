/// Tracks active OTP resend cooldown windows per email and flow bucket in memory
/// so navigating back and re-entering the OTP screen does not fire duplicate
/// resend requests within the backend's 2-minute protection window.
abstract final class OtpCooldownTracker {
  static const String registerBucket = 'register';
  static const String passwordResetBucket = 'password_reset';
  static const int defaultCooldownSeconds = 120;

  static final Map<String, DateTime> _cooldownUntil = {};

  static String _key(String email, String bucket) =>
      '$bucket:${email.trim().toLowerCase()}';

  static void recordSent(
    String email, {
    String bucket = registerBucket,
    int seconds = defaultCooldownSeconds,
    DateTime? now,
  }) {
    if (email.trim().isEmpty || seconds <= 0) return;
    final base = now ?? DateTime.now();
    _cooldownUntil[_key(email, bucket)] = base.add(Duration(seconds: seconds));
  }

  static int remainingSeconds(
    String email, {
    String bucket = registerBucket,
    DateTime? now,
  }) {
    if (email.trim().isEmpty) return 0;
    final until = _cooldownUntil[_key(email, bucket)];
    if (until == null) return 0;
    final diff = until.difference(now ?? DateTime.now()).inSeconds;
    if (diff <= 0) {
      _cooldownUntil.remove(_key(email, bucket));
      return 0;
    }
    return diff;
  }

  static void clear(String email, {String bucket = registerBucket}) {
    _cooldownUntil.remove(_key(email, bucket));
  }

  static void clearAll() {
    _cooldownUntil.clear();
  }
}
