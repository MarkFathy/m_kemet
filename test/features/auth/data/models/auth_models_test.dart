import 'package:flutter_test/flutter_test.dart';
import 'package:m_kemet/features/auth/data/models/auth/auth_response_model.dart';
import 'package:m_kemet/features/auth/data/models/auth/user_model.dart';
import 'package:m_kemet/features/auth/data/models/lookups/gender_model.dart';
import 'package:m_kemet/features/auth/data/models/terms/term_model.dart';
import 'package:m_kemet/features/user_type_selection/domain/entities/user_type/user_type.dart';

void main() {
  group('AuthResponseModel', () {
    test('parses nested data envelope with token, user, and requiresOtp=false', () {
      final auth = AuthResponseModel.fromJson({
        'message': 'Logged in',
        'data': {
          'auth_token': 'tok-123',
          'refresh_token': 'ref-456',
          'user': {
            'id': 10,
            'email': 'u@example.com',
            'name': 'User',
            'user_type': 'candidate',
            'is_verified': true,
          },
        },
      });

      expect(auth.accessToken, 'tok-123');
      expect(auth.refreshToken, 'ref-456');
      expect(auth.tokenType, 'Bearer');
      expect(auth.message, 'Logged in');
      expect(auth.requiresOtp, isFalse);
      expect(auth.user?.userType, UserType.jobSeeker);

      final json = auth.toJson();
      expect(json['auth_token'], 'tok-123');
      expect(json['requires_otp'], isFalse);
    });

    test('sets requiresOtp true when email_verified_at is null or requires_otp is 1', () {
      final unverified = AuthResponseModel.fromJson({
        'data': {
          'user': {
            'id': 11,
            'email': 'new@example.com',
            'name': 'New',
            'email_verified_at': null,
          },
        },
      });
      expect(unverified.requiresOtp, isTrue);

      final explicit = AuthResponseModel.fromJson({'requires_otp': 1});
      expect(explicit.requiresOtp, isTrue);
    });
  });

  group('UserModel', () {
    test('detects employer from company_name or role and extracts nested fields', () {
      final employer = UserModel.fromJson({
        'id': 5,
        'email': 'hr@acme.com',
        'company': {
          'name': 'Acme Corp',
          'cr_number': 'CR-999',
          'location': 'Cairo',
          'logo': 'https://acme.com/logo.png',
        },
        'current_country': {
          'id': 1,
          'name': 'Egypt',
          'code': 'EG',
          'flag': '🇪🇬',
        },
        'status': 'active',
      });

      expect(employer.userType, UserType.employer);
      expect(employer.companyName, 'Acme Corp');
      expect(employer.name, 'Acme Corp');
      expect(employer.crNumber, 'CR-999');
      expect(employer.location, 'Cairo');
      expect(employer.avatar, 'https://acme.com/logo.png');
      expect(employer.countryId, 1);
      expect(employer.isVerified, isTrue);

      final json = employer.toJson();
      expect(json['user_type'], 'company');
      expect(json['company_name'], 'Acme Corp');
    });
  });

  group('GenderModel', () {
    test('fromJson and toJson round-trip', () {
      final g = GenderModel.fromJson({'id': 1, 'name': 'Male'});
      expect(g.id, 1);
      expect(g.name, 'Male');
      expect(g.toJson(), {'id': 1, 'name': 'Male'});
    });
  });

  group('TermModel', () {
    test('fromJson uses defaults for missing optional fields and round-trips', () {
      final t = TermModel.fromJson({'id': 3, 'title': 'Privacy'});
      expect(t.id, 3);
      expect(t.title, 'Privacy');
      expect(t.slug, '');
      expect(t.isActive, isTrue);
      expect(t.sortOrder, 0);
      expect(t.toJson()['title'], 'Privacy');
    });
  });
}
