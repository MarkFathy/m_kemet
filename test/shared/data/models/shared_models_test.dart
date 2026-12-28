import 'package:flutter_test/flutter_test.dart';
import 'package:m_kemet/shared/data/models/candidate_model.dart';
import 'package:m_kemet/shared/data/models/country_model.dart';
import 'package:m_kemet/shared/data/models/profession_model.dart';

void main() {
  group('CandidateModel', () {
    test('parses nested API response and serializes back toJson', () {
      final entity = CandidateModel.fromJson({
        'id': 42,
        'user_id': 99,
        'profile_id': '12',
        'name': 'Ahmed Ali',
        'profession_title': 'Electrician',
        'experience_level': {'name': '5 years'},
        'qualification': {'name': 'Technical Diploma'},
        'languages': ['Arabic', 'English'],
        'gender': {'name': 'Male'},
        'age': '28',
        'current_country': {'name': 'Egypt', 'flag': '🇪🇬'},
        'target_countries': [
          {'name': 'Saudi Arabia'},
          {'name': 'UAE'},
        ],
        'passport_status': {'has_passport': true, 'status_label': 'Valid'},
        'is_verified': true,
        'is_bookmarked': true,
        'contact_request': {'status': 'pending'},
        'profile_photo': 'https://cdn.example.com/photo.jpg',
        'video': {
          'video_url': 'https://cdn.example.com/video.mp4',
          'thumbnail_url': 'https://cdn.example.com/thumb.jpg',
        },
        'expected_salary': '5000 SAR',
        'bio': 'Experienced technician',
        'email': 'ahmed@example.com',
        'phone': '+201000000000',
      });

      expect(entity.id, '42');
      expect(entity.userId, 99);
      expect(entity.profileId, 12);
      expect(entity.name, 'Ahmed Ali');
      expect(entity.profession, 'Electrician');
      expect(entity.experienceYears, '5 years');
      expect(entity.qualification, 'Technical Diploma');
      expect(entity.languages, 'Arabic, English');
      expect(entity.gender, 'Male');
      expect(entity.age, 28);
      expect(entity.currentCountry, 'Egypt');
      expect(entity.currentCountryFlag, '🇪🇬');
      expect(entity.targetCountries, 'Saudi Arabia, UAE');
      expect(entity.isValidPassport, isTrue);
      expect(entity.isVerified, isTrue);
      expect(entity.isSaved, isTrue);
      expect(entity.isContactRequested, isTrue);
      expect(entity.contactRequestStatus, 'pending');
      expect(entity.introVideoUrl, 'https://cdn.example.com/video.mp4');
      expect(entity.videoThumbnailUrl, 'https://cdn.example.com/thumb.jpg');

      final json = entity.toJson();
      expect(json['id'], '42');
      expect(json['name'], 'Ahmed Ali');
      expect(json['target_country_names'], ['Saudi Arabia', 'UAE']);

      final roundTripped = CandidateModel.fromJson(json);
      expect(roundTripped.currentCountryFlag, '🇪🇬');
      expect(roundTripped.videoThumbnailUrl, 'https://cdn.example.com/thumb.jpg');
      expect(roundTripped.isContactRequested, isTrue);
      expect(roundTripped.contactRequestStatus, 'pending');
    });

    test('treats rejected contact request as not requested', () {
      final entity = CandidateModel.fromJson({
        'id': 1,
        'already_sent': true,
        'contact_request_status': 'rejected',
      });
      expect(entity.isContactRequested, isFalse);
      expect(entity.contactRequestStatus, 'rejected');
    });

    test('extracts experience from profession_with_experience when experience_years is 0', () {
      final entity = CandidateModel.fromJson({
        'id': 2,
        'experience_years': 0,
        'profession_with_experience': 'Plumber | 3 years',
      });
      expect(entity.experienceYears, '3 years');
    });
  });

  group('CountryModel', () {
    test('fromJson and toJson round-trip', () {
      final entity = CountryModel.fromJson({
        'id': 1,
        'name': 'Egypt',
        'code': 'EG',
        'flag': '🇪🇬',
      });
      expect(entity.id, 1);
      expect(entity.name, 'Egypt');
      expect(entity.code, 'EG');
      expect(entity.toJson(), {
        'id': 1,
        'name': 'Egypt',
        'code': 'EG',
        'flag': '🇪🇬',
      });
    });

    test('parses string id defensively', () {
      final entity = CountryModel.fromJson({'id': '42', 'name': 'Egypt'});
      expect(entity.id, 42);
      expect(entity.name, 'Egypt');
    });
  });

  group('ProfessionModel', () {
    test('parses string id and falls back from title to name', () {
      final fromTitle = ProfessionModel.fromJson({
        'id': '7',
        'title': 'Welder',
        'category': 'Industrial',
      });
      expect(fromTitle.id, 7);
      expect(fromTitle.name, 'Welder');
      expect(fromTitle.category, 'Industrial');
      expect(fromTitle.toJson(), {
        'id': 7,
        'title': 'Welder',
        'category': 'Industrial',
      });

      final fromName = ProfessionModel.fromJson({'id': 8, 'name': 'Driver'});
      expect(fromName.name, 'Driver');
    });
  });
}
