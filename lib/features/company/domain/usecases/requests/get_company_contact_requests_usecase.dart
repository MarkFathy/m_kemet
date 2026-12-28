import 'package:fpdart/fpdart.dart';
import 'package:m_kemet/core/network/request_cancellation.dart';
import 'package:m_kemet/features/company/domain/entities/requests/company_contact_request_entity.dart';
import 'package:m_kemet/features/company/domain/entities/shared/company_failure.dart';
import 'package:m_kemet/features/company/domain/repositories/candidate_repository.dart';
import 'package:m_kemet/features/company/domain/usecases/shared/company_usecase.dart';

class GetCompanyContactRequestsUseCase
    extends CompanyNoParamsUseCase<List<CompanyContactRequestEntity>> {
  final CandidateRepository repository;

  const GetCompanyContactRequestsUseCase(this.repository);

  @override
  Future<Either<CompanyFailure, List<CompanyContactRequestEntity>>> call({
    RequestCancellation? cancellation,
  }) => repository.getCompanyContactRequests(cancellation: cancellation);
}
