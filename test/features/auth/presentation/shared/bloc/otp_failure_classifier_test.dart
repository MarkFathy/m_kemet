import 'package:flutter_test/flutter_test.dart';
import 'package:m_kemet/core/error/exceptions.dart';
import 'package:m_kemet/features/auth/data/models/auth/auth_response_model.dart';
import 'package:m_kemet/features/auth/data/models/auth/user_model.dart';
import 'package:m_kemet/features/auth/presentation/shared/bloc/otp_failure_classifier.dart';

void main() {
  group('OtpFailureClassifier', () {
    test('normalizes Arabic-Indic and Persian digits and strips spaces', () {
      expect(OtpFailureClassifier.normalizeOtpCode(' ١٢٣ ٤٥٦ '), '123456');
      expect(OtpFailureClassifier.normalizeOtpCode('۰۹۸۷۶۵'), '098765');
      expect(OtpFailureClassifier.normalizeOtpCode(' 12 34\u200E56 '), '123456');
    });

    test('detects unverified account from structured JSON flags', () {
      const ex1 = FetchDataException(
        403,
        'Forbidden',
        null,
        responseData: {'requires_otp': true},
      );
      const ex2 = FetchDataException(
        403,
        'Forbidden',
        null,
        responseData: {
          'data': {'email_verified': false},
        },
      );
      const ex3 = FetchDataException(
        422,
        'Error',
        null,
        responseData: {'error_code': 'email_not_verified'},
      );

      expect(OtpFailureClassifier.isUnverifiedAccountError(ex1), isTrue);
      expect(OtpFailureClassifier.isUnverifiedAccountError(ex2), isTrue);
      expect(OtpFailureClassifier.isUnverifiedAccountError(ex3), isTrue);
    });

    test('detects unverified account from Arabic and English messages', () {
      const arEx = FetchDataException(
        403,
        'حسابك غير مفعل، يرجى تفعيل البريد الإلكتروني أولاً',
        null,
      );
      const enEx = FetchDataException(
        403,
        'Your account is not verified. Please verify your email.',
        null,
      );

      expect(OtpFailureClassifier.isUnverifiedAccountError(arEx), isTrue);
      expect(OtpFailureClassifier.isUnverifiedAccountError(enEx), isTrue);
    });

    test('does NOT misclassify wrong credentials, local role mismatch, or network errors', () {
      const wrongPass = UnauthorizedException(
        401,
        'بيانات الدخول غير صحيحة',
        null,
      );
      const roleMismatch = ServerException(
        403,
        'هذا الحساب مسجل كشركة، يرجى تسجيل الدخول من بوابة أصحاب الأعمال.',
        null,
        responseData: {'local_role_mismatch': true},
      );
      const offline = NetworkException(
        NetworkErrorKind.noInternet,
        message: 'لا يوجد اتصال بالإنترنت',
      );

      expect(OtpFailureClassifier.isUnverifiedAccountError(wrongPass), isFalse);
      expect(
        OtpFailureClassifier.isUnverifiedAccountError(roleMismatch),
        isFalse,
      );
      expect(OtpFailureClassifier.isUnverifiedAccountError(offline), isFalse);
    });

    test('detects already verified and expired OTP errors', () {
      const alreadyAr = BadRequestException(400, 'الحساب مفعل بالفعل', null);
      const alreadyEn = BadRequestException(
        400,
        'Email is already verified',
        null,
      );
      const expiredAr = BadRequestException(
        400,
        'انتهت صلاحية رمز التحقق',
        null,
      );
      const expiredEn = BadRequestException(400, 'OTP code has expired', null);

      expect(OtpFailureClassifier.isAlreadyVerifiedError(alreadyAr), isTrue);
      expect(OtpFailureClassifier.isAlreadyVerifiedError(alreadyEn), isTrue);
      expect(OtpFailureClassifier.isExpiredOtpError(expiredAr), isTrue);
      expect(OtpFailureClassifier.isExpiredOtpError(expiredEn), isTrue);
    });

    test('extracts cooldown seconds from retryAfterSeconds, 429, and localized messages', () {
      const withHeader = FetchDataException(
        429,
        'Too many requests',
        null,
        retryAfterSeconds: 85,
      );
      const arabicTwoMin = FetchDataException(
        429,
        'يرجى الانتظار دقيقتين قبل إعادة إرسال الرمز',
        null,
      );
      const arabicSeconds = BadRequestException(
        400,
        'يرجى الانتظار ٩٠ ثانية قبل إعادة المحاولة',
        null,
      );
      const englishSeconds = FetchDataException(
        429,
        'Please wait 45 seconds before requesting another code',
        null,
      );
      const unrelated = BadRequestException(400, 'Invalid code', null);

      expect(OtpFailureClassifier.extractCooldownSeconds(withHeader), 85);
      expect(OtpFailureClassifier.extractCooldownSeconds(arabicTwoMin), 120);
      expect(OtpFailureClassifier.extractCooldownSeconds(arabicSeconds), 90);
      expect(OtpFailureClassifier.extractCooldownSeconds(englishSeconds), 45);
      expect(OtpFailureClassifier.extractCooldownSeconds(unrelated), isNull);
    });

    test('distinguishes 403 userPendingVerification from 403 userSuspended', () {
      const pendingByCode = FetchDataException(
        403,
        'Account pending verification',
        null,
        responseData: {'code': 'userPendingVerification'},
      );
      const pendingByIntFlag = FetchDataException(
        403,
        'Forbidden',
        null,
        responseData: {
          'data': {
            'is_verified': 0,
            'user': {'is_verified': 0},
          },
        },
      );
      const suspendedByCode = FetchDataException(
        403,
        'Account is not active',
        null,
        responseData: {'code': 'userSuspended'},
      );
      const suspendedArabic = FetchDataException(
        403,
        'حسابك معطل، يرجى التواصل مع الإدارة',
        null,
      );

      expect(
        OtpFailureClassifier.isUnverifiedAccountError(pendingByCode),
        isTrue,
      );
      expect(
        OtpFailureClassifier.isUnverifiedAccountError(pendingByIntFlag),
        isTrue,
      );
      expect(
        OtpFailureClassifier.isUnverifiedAccountError(suspendedByCode),
        isFalse,
      );
      expect(
        OtpFailureClassifier.isUnverifiedAccountError(suspendedArabic),
        isFalse,
      );
    });
  });

  group('UserModel & AuthResponseModel is_verified parsing', () {
    test('parses integer and string is_verified values accurately', () {
      final unverifiedInt = UserModel.fromJson({
        'id': 1,
        'name': 'Ahmed',
        'email': 'ahmed@example.com',
        'is_verified': 0,
      });
      final verifiedInt = UserModel.fromJson({
        'id': 2,
        'name': 'Sara',
        'email': 'sara@example.com',
        'is_verified': 1,
      });
      final unverifiedStr = UserModel.fromJson({
        'id': 3,
        'name': 'Ali',
        'email': 'ali@example.com',
        'is_verified': '0',
      });
      final verifiedByTimestamp = UserModel.fromJson({
        'id': 4,
        'name': 'Mona',
        'email': 'mona@example.com',
        'email_verified_at': '2026-01-01T10:00:00Z',
      });

      expect(unverifiedInt.isVerified, isFalse);
      expect(verifiedInt.isVerified, isTrue);
      expect(unverifiedStr.isVerified, isFalse);
      expect(verifiedByTimestamp.isVerified, isTrue);
    });

    test('AuthResponseModel handles register is_verified=0 and login is_verified=1', () {
      final registerEntity = AuthResponseModel.fromJson({
        'status': true,
        'message': 'يرجى تفعيل حسابك عبر رمز OTP',
        'data': {
          'is_verified': 0,
          'user': {
            'id': 10,
            'name': 'Ahmed',
            'email': 'ahmed@example.com',
            'is_verified': 0,
          },
        },
      });
      final loginEntity = AuthResponseModel.fromJson({
        'status': true,
        'message': 'Logged in',
        'data': {
          'is_verified': 1,
          'auth_token': 'tok_live',
          'refresh_token': 'ref_live',
          'user': {
            'id': 10,
            'name': 'Ahmed',
            'email': 'ahmed@example.com',
            'is_verified': 1,
          },
        },
      });

      expect(registerEntity.requiresOtp, isTrue);
      expect(registerEntity.user?.isVerified, isFalse);
      expect(loginEntity.requiresOtp, isFalse);
      expect(loginEntity.user?.isVerified, isTrue);
      expect(loginEntity.accessToken, 'tok_live');
    });
  });
}
