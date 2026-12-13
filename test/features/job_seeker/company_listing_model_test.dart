import 'package:flutter_test/flutter_test.dart';
import 'package:m_kemet/src/features/job_seeker/data/models/company_listing_model.dart';

void main() {
  group('CompanyListingModel.fromJson', () {
    test('parses complete API payload accurately', () {
      final json = <String, dynamic>{
        'id': 64,
        'user_id': null,
        'company_name': 'شركة أم كميت للتوظيف',
        'industry': 'الرعاية الصحية',
        'profession_id': 2,
        'profession': <String, dynamic>{
          'id': 2,
          'title': 'طبيب عام',
          'category': 'الرعاية الصحية والطب',
        },
        'salary': '5000.00',
        'age': '30',
        'country_id': 2,
        'country': <String, dynamic>{
          'id': 2,
          'name': 'المملكة العربية السعودية',
          'code': 'SA',
          'flag': '🇸🇦',
        },
        'city': 'الرياض',
        'address': 'شارع العليا',
        'created_at': '2026-12-09T13:12:46+00:00',
      };

      final entity = CompanyListingModel.fromJson(json);

      expect(entity.id, 64);
      expect(entity.userId, isNull);
      expect(entity.companyName, 'شركة أم كميت للتوظيف');
      expect(entity.industry, 'الرعاية الصحية');
      expect(entity.profession?.id, 2);
      expect(entity.profession?.name, 'طبيب عام');
      expect(entity.profession?.category, 'الرعاية الصحية والطب');
      expect(entity.formattedSalary, '5000');
      expect(entity.age, '30');
      expect(entity.country?.name, 'المملكة العربية السعودية');
      expect(entity.countryDisplay, '🇸🇦 المملكة العربية السعودية');
      expect(entity.locationSummary, '🇸🇦 المملكة العربية السعودية • الرياض');
      expect(entity.address, 'شارع العليا');
      expect(entity.formattedCreatedDate, '2026-12-09');
      expect(entity.hasOpportunityDetails, isTrue);
      expect(entity.hasLocationDetails, isTrue);
    });

    test('parses sparse payload with null optional fields safely', () {
      final json = <String, dynamic>{
        'id': 63,
        'user_id': 400,
        'company_name': '  teck core  ',
        'industry': '   ',
        'profession_id': null,
        'profession': null,
        'salary': null,
        'age': null,
        'country_id': null,
        'country': null,
        'city': '',
        'address': null,
        'created_at': '2026-12-09T09:22:49+00:00',
      };

      final entity = CompanyListingModel.fromJson(json);

      expect(entity.id, 63);
      expect(entity.userId, 400);
      expect(entity.companyName, 'teck core');
      expect(entity.industry, isNull);
      expect(entity.profession, isNull);
      expect(entity.formattedSalary, isNull);
      expect(entity.age, isNull);
      expect(entity.countryDisplay, isNull);
      expect(entity.locationSummary, isNull);
      expect(entity.city, isNull);
      expect(entity.address, isNull);
      expect(entity.formattedCreatedDate, '2026-12-09');
      expect(entity.hasOpportunityDetails, isFalse);
      expect(entity.hasLocationDetails, isFalse);
    });

    test('preserves non-zero decimal fractions in formattedSalary', () {
      final entity = CompanyListingModel.fromJson(<String, dynamic>{
        'id': 1,
        'company_name': 'Acme',
        'salary': '5250.50',
      });

      expect(entity.formattedSalary, '5250.50');
    });
  });
}
