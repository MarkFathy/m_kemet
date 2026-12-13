import 'package:m_kemet/src/core/error/exceptions.dart';

/// Classifies backend auth/OTP failures and normalizes OTP inputs so every
/// verification edge case (unverified login, cooldown/429, expired code,
/// already-verified account, Arabic-Indic digits) is handled deterministically.
abstract final class OtpFailureClassifier {
  static const int defaultCooldownSeconds = 120;

  static const Map<String, String> _localizedDigits = {
    '٠': '0',
    '١': '1',
    '٢': '2',
    '٣': '3',
    '٤': '4',
    '٥': '5',
    '٦': '6',
    '٧': '7',
    '٨': '8',
    '٩': '9',
    '۰': '0',
    '۱': '1',
    '۲': '2',
    '۳': '3',
    '۴': '4',
    '۵': '5',
    '۶': '6',
    '۷': '7',
    '۸': '8',
    '۹': '9',
  };

  /// Converts Arabic-Indic / Persian numerals to ASCII digits and strips
  /// whitespace and bidirectional control characters.
  static String normalizeOtpCode(String raw) {
    final buffer = StringBuffer();
    for (final rune in raw.runes) {
      final char = String.fromCharCode(rune);
      final mapped = _localizedDigits[char] ?? char;
      if (mapped.trim().isEmpty ||
          rune == 0x200B ||
          rune == 0x200E ||
          rune == 0x200F) {
        continue;
      }
      buffer.write(mapped);
    }
    return buffer.toString();
  }

  /// Returns `true` when [exception] indicates the user's account exists but
  /// has not completed email/OTP verification yet.
  static bool isUnverifiedAccountError(ServerException exception) {
    if (exception is NetworkException || exception is CancelledException) {
      return false;
    }

    final body = exception.responseData;
    if (body != null && body['local_role_mismatch'] == true) {
      return false;
    }

    if (_isSuspendedAccountError(exception)) {
      return false;
    }

    if (_hasUnverifiedFlag(body)) {
      return true;
    }

    if (!const {400, 401, 403, 422}.contains(exception.statusCode)) {
      return false;
    }

    final combined = _combinedText(exception);
    if (combined.isEmpty) return false;

    return _unverifiedKeywords.any(combined.contains);
  }

  /// Returns `true` when the backend reports that the account is already
  /// verified (e.g. verified on another device or duplicate verification).
  static bool isAlreadyVerifiedError(ServerException exception) {
    if (exception is NetworkException || exception is CancelledException) {
      return false;
    }

    final code = _extractErrorCode(exception.responseData);
    if (code != null &&
        (code.contains('already_verified') ||
            code.contains('already_active'))) {
      return true;
    }

    final combined = _combinedText(exception);
    return _alreadyVerifiedKeywords.any(combined.contains);
  }

  /// Returns `true` when the backend reports that the submitted OTP code has
  /// expired.
  static bool isExpiredOtpError(ServerException exception) {
    if (exception is NetworkException || exception is CancelledException) {
      return false;
    }

    final code = _extractErrorCode(exception.responseData);
    if (code != null && code.contains('expired')) {
      return true;
    }

    final combined = _combinedText(exception);
    return _expiredKeywords.any(combined.contains);
  }

  /// Extracts remaining cooldown seconds when the backend enforces a resend
  /// wait window (e.g. HTTP 429 or a 2-minute resend protection message).
  /// Returns `null` if the failure is not a cooldown/rate-limit error.
  static int? extractCooldownSeconds(
    ServerException exception, {
    int fallbackSeconds = defaultCooldownSeconds,
  }) {
    if (exception is NetworkException || exception is CancelledException) {
      return null;
    }

    if (exception.retryAfterSeconds != null &&
        exception.retryAfterSeconds! > 0) {
      return exception.retryAfterSeconds!.clamp(1, 600);
    }

    final combined = _combinedText(exception);
    final isRateLimited =
        exception.statusCode == 429 ||
        _cooldownKeywords.any(combined.contains);
    if (!isRateLimited) {
      return null;
    }

    final parsedFromText = _parseDurationFromMessage(combined);
    if (parsedFromText != null && parsedFromText > 0) {
      return parsedFromText.clamp(5, 600);
    }

    return fallbackSeconds;
  }

  static bool _hasUnverifiedFlag(Map<String, dynamic>? body) {
    if (body == null) return false;
    final nested = body['data'] is Map
        ? Map<String, dynamic>.from(body['data'] as Map)
        : null;
    final nestedUser = nested?['user'] is Map
        ? Map<String, dynamic>.from(nested!['user'] as Map)
        : (body['user'] is Map
              ? Map<String, dynamic>.from(body['user'] as Map)
              : null);

    bool isTruthy(dynamic value) {
      if (value is bool) return value;
      if (value is num) return value == 1;
      final s = value?.toString().trim().toLowerCase();
      return s == 'true' || s == '1';
    }

    bool isFalsyExplicit(dynamic value) {
      if (value is bool) return !value;
      if (value is num) return value == 0;
      final s = value?.toString().trim().toLowerCase();
      return s == 'false' || s == '0';
    }

    for (final source in [body, nested, nestedUser]) {
      if (source == null) continue;
      if (isTruthy(source['requires_otp']) ||
          isTruthy(source['requires_verification']) ||
          isTruthy(source['otp_required']) ||
          isTruthy(source['needs_verification']) ||
          isTruthy(source['unverified'])) {
        return true;
      }
      if (isFalsyExplicit(source['email_verified']) ||
          isFalsyExplicit(source['is_verified']) ||
          isFalsyExplicit(source['verified'])) {
        return true;
      }
      if (source.containsKey('email_verified_at') &&
          source['email_verified_at'] == null) {
        return true;
      }
    }

    final code = _extractErrorCode(body);
    if (code != null &&
        (code.contains('unverified') ||
            code.contains('not_verified') ||
            code.contains('verify_email') ||
            code.contains('otp_required') ||
            code.contains('pending_verification') ||
            code.contains('userpendingverification'))) {
      return true;
    }

    return false;
  }

  static bool _isSuspendedAccountError(ServerException exception) {
    final code = _extractErrorCode(exception.responseData);
    if (code != null &&
        (code.contains('suspended') ||
            code.contains('banned') ||
            code.contains('blocked'))) {
      return true;
    }
    final status = exception.responseData?['status']?.toString().toLowerCase();
    final nestedStatus = exception.responseData?['data'] is Map
        ? (exception.responseData!['data'] as Map)['status']
              ?.toString()
              .toLowerCase()
        : null;
    if (status == 'suspended' || nestedStatus == 'suspended') {
      return true;
    }
    final combined = _combinedText(exception);
    return _suspendedKeywords.any(combined.contains);
  }

  static String? _extractErrorCode(Map<String, dynamic>? body) {
    if (body == null) return null;
    final nested = body['data'] is Map
        ? Map<String, dynamic>.from(body['data'] as Map)
        : null;
    for (final source in [body, nested]) {
      if (source == null) continue;
      final raw = source['error_code'] ?? source['code'] ?? source['error'];
      if (raw is String && raw.trim().isNotEmpty) {
        return raw.trim().toLowerCase();
      }
    }
    return null;
  }

  static String _combinedText(ServerException exception) {
    final buffer = StringBuffer(exception.message.toLowerCase());
    final issues = exception.validationIssues;
    if (issues != null) {
      for (final issue in issues) {
        buffer
          ..write(' ')
          ..write(issue.toLowerCase());
      }
    }
    return buffer.toString();
  }

  static int? _parseDurationFromMessage(String message) {
    final normalized = StringBuffer();
    for (final rune in message.runes) {
      final char = String.fromCharCode(rune);
      normalized.write(_localizedDigits[char] ?? char);
    }
    final text = normalized.toString();

    if (text.contains('دقيقتين') || text.contains('دقيقتان')) {
      return 120;
    }

    final minuteMatch = RegExp(
      r'(\d+)\s*(?:min|minute|minutes|دقيقة|دقائق|دقايق)',
    ).firstMatch(text);
    if (minuteMatch != null) {
      final minutes = int.tryParse(minuteMatch.group(1) ?? '');
      if (minutes != null && minutes > 0) return minutes * 60;
    }

    final secondMatch = RegExp(
      r'(\d+)\s*(?:sec|second|seconds|ثانية|ثوان|ثواني)',
    ).firstMatch(text);
    if (secondMatch != null) {
      final seconds = int.tryParse(secondMatch.group(1) ?? '');
      if (seconds != null && seconds > 0) return seconds;
    }

    final bareNumber = RegExp(r'\b(\d{1,3})\b').firstMatch(text);
    if (bareNumber != null) {
      final value = int.tryParse(bareNumber.group(1) ?? '');
      if (value != null && value >= 5) return value;
    }

    return null;
  }

  static const List<String> _suspendedKeywords = [
    'suspended',
    'usersuspended',
    'banned',
    'حساب معطل',
    'حسابك معطل',
    'الحساب معطل',
    'تم تعليق',
    'تم إيقاف',
    'تم ايقاف',
    'موقوف',
    'محظور',
  ];

  static const List<String> _unverifiedKeywords = [
    'not verified',
    'unverified',
    'verify your email',
    'verify your account',
    'email verification',
    'account is not active',
    'account not active',
    'not activated',
    'activate your account',
    'please verify',
    'requires verification',
    'otp verification',
    'غير مفعل',
    'غير مفعّل',
    'غير موثق',
    'لم يتم تفعيل',
    'تفعيل الحساب',
    'تفعيل حسابك',
    'تفعيل البريد',
    'تأكيد البريد',
    'التحقق من البريد',
    'يرجى تفعيل',
    'فعّل حسابك',
    'فعل حسابك',
    'حسابك غير نشط',
  ];

  static const List<String> _alreadyVerifiedKeywords = [
    'already verified',
    'already active',
    'already activated',
    'مفعل بالفعل',
    'مفعّل بالفعل',
    'مفعل مسبقا',
    'مفعل مسبقاً',
    'تم تفعيله بالفعل',
    'تم تفعيل الحساب مسبقا',
    'تم تفعيل الحساب مسبقاً',
    'موثق بالفعل',
  ];

  static const List<String> _expiredKeywords = [
    'expired',
    'منتهي',
    'منتهية',
    'انتهت صلاحية',
    'انتهى وقت',
    'انتهت مدة',
  ];

  static const List<String> _cooldownKeywords = [
    'too many',
    'please wait',
    'wait before',
    'try again in',
    'try again after',
    'cooldown',
    'rate limit',
    'انتظر',
    'انتظار',
    'دقيقتين',
    'قبل إعادة',
    'محاولات كثيرة',
    'بعد قليل',
  ];
}
