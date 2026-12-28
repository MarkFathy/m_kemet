import 'package:fpdart/fpdart.dart';
import 'package:m_kemet/core/network/request_cancellation.dart';
import 'package:m_kemet/features/company/domain/entities/candidate_detail/contact_request_result_entity.dart';
import 'package:m_kemet/features/company/domain/entities/requests/company_contact_request_entity.dart';
import 'package:m_kemet/features/company/domain/entities/shared/company_failure.dart';
import 'package:m_kemet/shared/domain/entities/candidate_entity.dart';

abstract interface class CandidateRepository {
  Future<Either<CompanyFailure, CandidateEntity>> getCandidateDetail(
    String candidateId, {
    RequestCancellation? cancellation,
  });

  Future<Either<CompanyFailure, ContactRequestResultEntity>> sendContactRequest(
    String candidateId, {
    RequestCancellation? cancellation,
  });

  Future<Either<CompanyFailure, List<CompanyContactRequestEntity>>>
  getCompanyContactRequests({RequestCancellation? cancellation});

  bool isCandidateContactRequested(String identifier);

  String? getCachedContactStatus(String identifier);

  Future<void> cacheCandidateContactRequest(
    String identifier,
    String statusLabel,
  );

  Future<void> clearCandidateContactRequestCache(String identifier);
}
