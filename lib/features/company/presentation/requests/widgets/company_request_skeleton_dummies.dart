import 'package:m_kemet/features/company/domain/entities/requests/company_contact_request_entity.dart';

/// Network-free dummy fixtures for company contact request loading skeletons.
abstract final class CompanyRequestSkeletonDummies {
  static const CompanyContactRequestEntity contactRequest =
      CompanyContactRequestEntity(
        id: 0,
        code: '#REQ-0000',
        name: 'Candidate Full Name',
        profession: 'Software Engineer',
        requestDate: '2026-01-01',
        status: 'pending',
        statusLabel: 'Pending Review',
      );

  static List<CompanyContactRequestEntity> contactRequestList({int count = 4}) =>
      List<CompanyContactRequestEntity>.filled(count, contactRequest);
}
