import 'package:flutter_test/flutter_test.dart';
import 'package:m_kemet/features/job_seeker/data/models/companies/paginated_companies_model.dart';
import 'package:m_kemet/features/job_seeker/data/models/contact_requests/contact_request_model.dart';
import 'package:m_kemet/features/job_seeker/data/models/lookups/experience_level_model.dart';
import 'package:m_kemet/features/job_seeker/data/models/lookups/qualification_model.dart';
import 'package:m_kemet/features/job_seeker/data/models/profile/candidate_document_model.dart';
import 'package:m_kemet/features/job_seeker/data/models/profile/candidate_profile_detail_model.dart';
import 'package:m_kemet/features/job_seeker/data/models/profile/candidate_profile_update_request_model.dart';
import 'package:m_kemet/features/job_seeker/domain/entities/profile/update_candidate_profile_params.dart';
import '../../fixtures/job_seeker_api_fixtures.dart';

void main() {
  group('CandidateDocumentModel', () {
    test('parses alternate field names, supports freezed equality, and maps toEntity()', () {
      final doc = CandidateDocumentModel.fromJson({
        'id': '9',
        'type': 'passport',
        'path': '/files/p.pdf',
        'file_name': 'passport.pdf',
        'file_size': '1024',
        'url': 'https://cdn.example.invalid/p.pdf',
        'is_approved': 1,
      });
      final copy = doc.copyWith(id: 9);

      expect(doc, copy);
      expect(doc.id, 9);
      expect(doc.documentType, 'passport');
      expect(doc.originalName, 'passport.pdf');
      expect(doc.fileSize, 1024);
      expect(doc.isApproved, isTrue);
      expect(doc.toJson()['document_type'], 'passport');
      expect(doc.toEntity().id, 9);
      expect(doc.toEntity().documentType, 'passport');
    });
  });

  group('CandidateProfileDetailModel', () {
    test('parses sanitized Postman envelope and maps toEntity()', () {
      final model = CandidateProfileDetailModel.fromJson(
        JobSeekerApiFixtures.candidateProfileResponse,
      );
      final entity = model.toEntity();

      expect(model.id, 33);
      expect(entity.name, 'Sample Candidate');
      expect(entity.genderId, 1);
      expect(entity.currentCountryId, 2);
      expect(entity.qualificationId, 3);
      expect(entity.qualification, 'Bachelor');
      expect(entity.experienceLevelId, 4);
      expect(entity.professionId, 5);
      expect(entity.targetCountryIds, [10, 11]);
      expect(entity.willingToTravel, isTrue);
      expect(entity.videoUrl, 'https://cdn.example.invalid/intro.mp4');
      expect(entity.completionPercentage, 85);
      expect(entity.status, 'approved');
      expect(entity.canApply, isTrue);
      expect(entity.documents, hasLength(1));
    });
  });

  group('CandidateProfileUpdateRequestModel', () {
    test('maps fromParams and omits null/empty fields from toJson', () {
      final req = CandidateProfileUpdateRequestModel.fromParams(
        const UpdateCandidateProfileParams(
          name: 'Sample User',
          birthDate: '',
          expectedSalary: ' 5000 ',
          skills: ['Welding'],
          targetCountryIds: [],
        ),
      );
      expect(req.toJson(), {
        'name': 'Sample User',
        'expected_salary': '5000',
        'skills': ['Welding'],
      });
    });
  });

  group('ContactRequestModel', () {
    test('parses employer object, round-trips toJson, and maps toEntity()', () {
      final model = ContactRequestModel.fromJson(
        JobSeekerApiFixtures.contactRequestPayload,
      );
      final entity = model.toEntity();

      expect(model.id, 21);
      expect(entity.employerId, 8);
      expect(entity.employerName, 'Sample Corp');
      expect(entity.employerLogo, 'https://cdn.example.invalid/logo.png');
      expect(entity.message, 'Sample interview message');
      expect(model.toJson()['employer_name'], 'Sample Corp');
    });
  });

  group('PaginatedCompaniesModel', () {
    test('parses paginated envelope and maps toEntity()', () {
      final model = PaginatedCompaniesModel.fromApiResponse(
        JobSeekerApiFixtures.paginatedCompaniesResponse,
        requestedPage: 1,
        requestedPerPage: 10,
      );
      final entity = model.toEntity();

      expect(entity.currentPage, 1);
      expect(entity.lastPage, 2);
      expect(entity.total, 20);
      expect(entity.hasMore, isTrue);
      expect(entity.companies, hasLength(1));
      expect(entity.companies.first.companyName, 'Sample Engineering Co');
    });
  });

  group('ExperienceLevelModel & QualificationModel', () {
    test('parse, serialize, and map toEntity()', () {
      final exp = ExperienceLevelModel.fromJson({'id': '2', 'name': '3-5 years'});
      expect(exp.id, 2);
      expect(exp.toJson(), {'id': 2, 'name': '3-5 years'});
      expect(exp.toEntity().name, '3-5 years');

      final qual = QualificationModel.fromJson({
        'id': '4',
        'title': 'Diploma',
        'code': 'DIP',
      });
      expect(qual.id, 4);
      expect(qual.name, 'Diploma');
      expect(qual.toJson(), {'id': 4, 'name': 'Diploma', 'code': 'DIP'});
      expect(qual.toEntity().code, 'DIP');
    });
  });
}
