import 'package:flutter_test/flutter_test.dart';
import 'package:m_kemet/features/job_seeker/data/models/candidate_document_model.dart';
import 'package:m_kemet/features/job_seeker/data/models/candidate_profile_detail_model.dart';
import 'package:m_kemet/features/job_seeker/data/models/candidate_profile_update_request.dart';
import 'package:m_kemet/features/job_seeker/data/models/contact_request_model.dart';
import 'package:m_kemet/features/job_seeker/data/models/experience_level_model.dart';
import 'package:m_kemet/features/job_seeker/data/models/qualification_model.dart';

void main() {
  group('CandidateDocumentModel', () {
    test('parses alternate field names and round-trips toJson', () {
      final doc = CandidateDocumentModel.fromJson({
        'id': '9',
        'type': 'passport',
        'path': '/files/p.pdf',
        'file_name': 'passport.pdf',
        'file_size': '1024',
        'url': 'https://cdn.example.com/p.pdf',
        'is_approved': 1,
      });

      expect(doc.id, 9);
      expect(doc.documentType, 'passport');
      expect(doc.originalName, 'passport.pdf');
      expect(doc.fileSize, 1024);
      expect(doc.isApproved, isTrue);
      expect(doc.toJson()['document_type'], 'passport');
    });
  });

  group('CandidateProfileDetailModel', () {
    test('parses nested data/profile envelope and filters API status words', () {
      final detail = CandidateProfileDetailModel.fromJson({
        'status': 'success',
        'data': {
          'profile': {
            'id': 33,
            'full_name': 'Youssef',
            'email': 'y@example.com',
            'gender': {'id': 1, 'name': 'Male'},
            'current_country': {'id': 2, 'name': 'Egypt'},
            'qualification': {'id': 3, 'name': 'Bachelor'},
            'experience_level': {'id': 4, 'name': 'Mid'},
            'profession': {'id': 5, 'title': 'Engineer'},
            'target_countries': [
              {'id': 10},
              11,
            ],
            'languages': ['Arabic', 'English'],
            'skills': ['AutoCAD'],
            'willing_to_travel': 1,
            'video': {'file_url': 'https://cdn.example.com/v.mp4'},
            'completion_percentage': '85',
            'approval_status': 'approved',
            'can_apply': 'true',
            'documents': [
              {'id': 1, 'document_type': 'cv'},
            ],
          },
        },
      });

      expect(detail.id, 33);
      expect(detail.name, 'Youssef');
      expect(detail.genderId, 1);
      expect(detail.currentCountryId, 2);
      expect(detail.qualificationId, 3);
      expect(detail.qualification, 'Bachelor');
      expect(detail.experienceLevelId, 4);
      expect(detail.professionId, 5);
      expect(detail.targetCountryIds, [10, 11]);
      expect(detail.willingToTravel, isTrue);
      expect(detail.videoUrl, 'https://cdn.example.com/v.mp4');
      expect(detail.completionPercentage, 85);
      expect(detail.status, 'approved');
      expect(detail.canApply, isTrue);
      expect(detail.documents, hasLength(1));
    });
  });

  group('CandidateProfileUpdateRequest', () {
    test('omits null and empty fields from toJson', () {
      const req = CandidateProfileUpdateRequest(
        name: 'Ali',
        birthDate: '',
        expectedSalary: ' 5000 EGP ',
        skills: ['Welding'],
        targetCountryIds: [],
      );
      expect(req.toJson(), {
        'name': 'Ali',
        'expected_salary': '5000 EGP',
        'skills': ['Welding'],
      });
    });
  });

  group('ContactRequestModel', () {
    test('parses employer object and round-trips toJson', () {
      final req = ContactRequestModel.fromJson({
        'id': '21',
        'employer': {
          'id': 8,
          'company_name': 'Delta Co',
          'logo_url': 'https://delta.com/logo.png',
        },
        'notes': 'Interview invite',
        'status': 'pending',
        'request_date': '2026-02-01',
      });

      expect(req.id, 21);
      expect(req.employerId, 8);
      expect(req.employerName, 'Delta Co');
      expect(req.employerLogo, 'https://delta.com/logo.png');
      expect(req.message, 'Interview invite');
      expect(req.toJson()['employer_name'], 'Delta Co');
    });
  });

  group('ExperienceLevelModel & QualificationModel', () {
    test('parse and serialize round-trip', () {
      final exp = ExperienceLevelModel.fromJson({'id': '2', 'name': '3-5 years'});
      expect(exp.id, 2);
      expect(exp.toJson(), {'id': 2, 'name': '3-5 years'});

      final qual = QualificationModel.fromJson({
        'id': '4',
        'title': 'Diploma',
        'code': 'DIP',
      });
      expect(qual.id, 4);
      expect(qual.name, 'Diploma');
      expect(qual.toJson(), {'id': 4, 'name': 'Diploma', 'code': 'DIP'});
    });
  });
}
