import 'package:flutter_test/flutter_test.dart';
import 'package:m_kemet/features/candidate_search/data/models/search/candidate_search_filter_model.dart';
import 'package:m_kemet/features/candidate_search/domain/entities/search/candidate_search_filter_entity.dart';

void main() {
  group('CandidateSearchFilterModel', () {
    test('maps entity fields and serializes query params matching backend contract', () {
      const entity = CandidateSearchFilterEntity(
        searchQuery: '  eng  ',
        countryId: 1,
        countryName: 'Egypt',
        professionId: 2,
        professionName: 'Engineer',
        gender: 'ذكر',
        isValidPassport: false,
        experienceLevelId: 3,
        experienceYears: '5',
        qualificationId: 4,
      );

      final model = CandidateSearchFilterModel.fromEntity(entity);
      expect(model.toQueryParams(), {
        'keyword': 'eng',
        'search': 'eng',
        'q': 'eng',
        'country_id': 1,
        'country': 'Egypt',
        'profession_id': 2,
        'profession': 'Engineer',
        'gender': 'ذكر',
        'gender_id': 1,
        'passport_status': 0,
        'is_valid_passport': 0,
        'has_passport': 0,
        'experience_level_id': 3,
        'qualification_id': 4,
      });
    });

    test('omits "الكل" placeholders and empty query', () {
      final model = CandidateSearchFilterModel.fromEntity(
        const CandidateSearchFilterEntity(
          searchQuery: '   ',
          countryName: 'الكل',
          professionName: 'الكل',
          gender: 'الكل',
        ),
      );
      expect(model.toQueryParams(), isEmpty);
    });

    test('maps female gender to gender_id 2', () {
      final arModel = CandidateSearchFilterModel.fromEntity(
        const CandidateSearchFilterEntity(gender: 'أنثى'),
      );
      final enModel = CandidateSearchFilterModel.fromEntity(
        const CandidateSearchFilterEntity(gender: 'female'),
      );
      expect(arModel.toQueryParams()['gender_id'], 2);
      expect(enModel.toQueryParams()['gender_id'], 2);
    });
  });
}
