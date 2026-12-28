import 'package:flutter_test/flutter_test.dart';
import 'package:m_kemet/features/job_seeker/data/models/companies/company_listing_model.dart';
import 'package:m_kemet/features/job_seeker/presentation/shared/company_display_mapper.dart';

void main() {
  group('CompanyListingModel.fromJson', () {
    test('parses complete API payload accurately and maps toEntity()', () {
      final json = <String, dynamic>{
        'id': 1,
        'user_id': 7,
        'company_name': 'شركة البناء المتطورة',
        'industry': 'المقاولات والتشييد',
        'profession_id': 2,
        'profession': <String, dynamic>{
          'id': 2,
          'title': 'سائق شاحنة ثقيلة',
          'category': 'النقل واللوجستيات',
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
        'address': 'شارع الملك فهد',
        'created_at': '2026-12-09T18:55:27.000000Z',
      };

      final model = CompanyListingModel.fromJson(json);
      final entity = model.toEntity();

      expect(model.copyWith(id: 1), model);
      expect(entity.id, 1);
      expect(entity.userId, 7);
      expect(entity.companyName, 'شركة البناء المتطورة');
      expect(entity.industry, 'المقاولات والتشييد');
      expect(entity.professionId, 2);
      expect(entity.profession?.name, 'سائق شاحنة ثقيلة');
      expect(entity.profession?.category, 'النقل واللوجستيات');
      expect(entity.displayFormattedSalary, '5000');
      expect(entity.age, '30');
      expect(entity.countryId, 2);
      expect(entity.displayCountry, '🇸🇦 المملكة العربية السعودية');
      expect(entity.displayLocationSummary, '🇸🇦 المملكة العربية السعودية • الرياض');
      expect(entity.address, 'شارع الملك فهد');
      expect(entity.displayCreatedDate, '2026-12-09');
      expect(entity.hasOpportunityDetails, isTrue);
      expect(entity.hasLocationDetails, isTrue);
    });

    test('parses sparse payload with null optional fields safely', () {
      final json = <String, dynamic>{
        'id': '12',
        'company_name': 'شركة أفق',
        'industry': '',
        'profession': null,
        'salary': '   ',
        'age': null,
        'country': null,
        'city': '',
        'address': null,
        'created_at': '2026-12-09T00:00:00Z',
      };

      final entity = CompanyListingModel.fromJson(json).toEntity();

      expect(entity.id, 12);
      expect(entity.companyName, 'شركة أفق');
      expect(entity.industry, isNull);
      expect(entity.profession, isNull);
      expect(entity.displayFormattedSalary, isNull);
      expect(entity.age, isNull);
      expect(entity.displayCountry, isNull);
      expect(entity.displayLocationSummary, isNull);
      expect(entity.hasOpportunityDetails, isFalse);
      expect(entity.hasLocationDetails, isFalse);
      expect(entity.displayCreatedDate, '2026-12-09');
    });

    test('preserves non-zero decimal fractions in displayFormattedSalary', () {
      final json = <String, dynamic>{
        'id': 3,
        'company_name': 'Test Co',
        'salary': '5250.5',
      };

      final entity = CompanyListingModel.fromJson(json).toEntity();
      expect(entity.displayFormattedSalary, '5250.50');
    });
  });
}
