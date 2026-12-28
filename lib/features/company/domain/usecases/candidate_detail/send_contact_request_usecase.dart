import 'package:fpdart/fpdart.dart';
import 'package:m_kemet/core/network/request_cancellation.dart';
import 'package:m_kemet/features/company/domain/entities/candidate_detail/contact_request_result_entity.dart';
import 'package:m_kemet/features/company/domain/entities/shared/company_failure.dart';
import 'package:m_kemet/features/company/domain/repositories/candidate_repository.dart';
import 'package:m_kemet/features/company/domain/usecases/shared/company_usecase.dart';

class SendContactRequestUseCase
    extends CompanyUseCase<ContactRequestResultEntity, String> {
  final CandidateRepository repository;

  const SendContactRequestUseCase(this.repository);

  @override
  Future<Either<CompanyFailure, ContactRequestResultEntity>> call(
    String params, {
    RequestCancellation? cancellation,
  }) => repository.sendContactRequest(params, cancellation: cancellation);
}
