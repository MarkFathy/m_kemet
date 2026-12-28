import 'package:flutter_test/flutter_test.dart';
import 'package:m_kemet/core/network/request_cancellation.dart';
import 'package:m_kemet/features/job_seeker/domain/entities/contact_requests/contact_request_entity.dart';
import 'package:m_kemet/features/job_seeker/domain/entities/contact_requests/request_approval_status.dart';
import 'package:m_kemet/features/job_seeker/domain/entities/lookups/experience_level_entity.dart';
import 'package:m_kemet/features/job_seeker/domain/entities/lookups/job_seeker_lookups_entity.dart';
import 'package:m_kemet/features/job_seeker/domain/entities/lookups/qualification_entity.dart';
import 'package:m_kemet/features/job_seeker/domain/entities/profile/update_candidate_profile_params.dart';
import 'package:m_kemet/features/job_seeker/domain/entities/shared/job_seeker_failure.dart';
import 'package:m_kemet/shared/domain/entities/country_entity.dart';
import 'package:m_kemet/shared/domain/entities/profession_entity.dart';

void main() {
  group('RequestApprovalStatus', () {
    test('fromApiValue maps API status strings defensively', () {
      expect(
        RequestApprovalStatus.fromApiValue('approved'),
        RequestApprovalStatus.approved,
      );
      expect(
        RequestApprovalStatus.fromApiValue('  ACCEPTED  '),
        RequestApprovalStatus.approved,
      );
      expect(
        RequestApprovalStatus.fromApiValue('rejected'),
        RequestApprovalStatus.rejected,
      );
      expect(
        RequestApprovalStatus.fromApiValue('pending'),
        RequestApprovalStatus.pending,
      );
      expect(
        RequestApprovalStatus.fromApiValue(null),
        RequestApprovalStatus.pending,
      );
      expect(
        RequestApprovalStatus.fromApiValue('unknown'),
        RequestApprovalStatus.pending,
      );
    });
  });

  group('RequestCancellation', () {
    test('fires listeners once and invokes immediately when already cancelled', () {
      final token = RequestCancellation();
      var calls = 0;
      void listener() => calls++;

      token
        ..addListener(listener)
        ..cancel('first')
        ..cancel('second');
      expect(token.isCancelled, isTrue);
      expect(token.reason, 'first');
      expect(calls, 1);

      var lateCalls = 0;
      token.addListener(() => lateCalls++);
      expect(lateCalls, 1);

      token.removeListener(listener);
    });
  });

  group('Freezed domain types equality & helpers', () {
    test('JobSeekerFailure preserves backendMessage and supports equality', () {
      const f1 = JobSeekerFailure.server(
        statusCode: 422,
        backendMessage: 'Invalid salary',
      );
      const f2 = JobSeekerFailure.server(
        statusCode: 422,
        backendMessage: 'Invalid salary',
      );
      expect(f1, f2);
      expect(
        const JobSeekerFailure.fileTooLarge(maxMb: 25),
        const JobSeekerFailure.fileTooLarge(maxMb: 25),
      );
    });

    test('ContactRequestEntity exposes approvalStatus and initiatedBy helper', () {
      const entity = ContactRequestEntity(
        id: 10,
        status: 'accepted',
        initiatedBy: 'candidate',
      );
      expect(entity.approvalStatus, RequestApprovalStatus.approved);
      expect(entity.isInitiatedByCandidate, isTrue);

      const companyReq = ContactRequestEntity(
        id: 11,
        status: 'rejected',
        initiatedBy: 'company',
      );
      expect(companyReq.approvalStatus, RequestApprovalStatus.rejected);
      expect(companyReq.isInitiatedByCandidate, isFalse);
    });

    test('JobSeekerLookupsEntity holds pure domain entities with equality', () {
      const a = JobSeekerLookupsEntity(
        professions: [ProfessionEntity(id: 1, name: 'Dev')],
        experienceLevels: [ExperienceLevelEntity(id: 1, name: 'Mid')],
        qualifications: [QualificationEntity(id: 1, name: 'BSc')],
        countries: [CountryEntity(id: 1, name: 'Egypt')],
      );
      const b = JobSeekerLookupsEntity(
        professions: [ProfessionEntity(id: 1, name: 'Dev')],
        experienceLevels: [ExperienceLevelEntity(id: 1, name: 'Mid')],
        qualifications: [QualificationEntity(id: 1, name: 'BSc')],
        countries: [CountryEntity(id: 1, name: 'Egypt')],
      );
      expect(a, b);
    });

    test('UpdateCandidateProfileParams supports copyWith and equality', () {
      const p1 = UpdateCandidateProfileParams(name: 'Ali', professionId: 3);
      final p2 = p1.copyWith(expectedSalary: '5000 EGP');
      expect(p2.name, 'Ali');
      expect(p2.expectedSalary, '5000 EGP');
      expect(p1 == p2, isFalse);
    });
  });
}
