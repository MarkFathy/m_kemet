import 'package:fpdart/fpdart.dart';
import 'package:m_kemet/core/error/failure.dart';
import 'package:m_kemet/features/company/data/models/company_contact_request_model.dart';
import 'package:m_kemet/shared/domain/entities/candidate_entity.dart';

abstract class CandidateRepository {
  Future<Either<Failure, CandidateEntity>> getCandidateDetail(
    String candidateId,
  );
  Future<Either<Failure, Map<String, dynamic>>> sendContactRequest(
    String candidateId,
  );
  Future<Either<Failure, List<CompanyContactRequestModel>>>
  getCompanyContactRequests();
}
