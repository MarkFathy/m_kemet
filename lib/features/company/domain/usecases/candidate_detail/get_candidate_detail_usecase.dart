import 'package:fpdart/fpdart.dart';
import 'package:m_kemet/core/network/request_cancellation.dart';
import 'package:m_kemet/features/company/domain/entities/shared/company_failure.dart';
import 'package:m_kemet/features/company/domain/repositories/candidate_repository.dart';
import 'package:m_kemet/features/company/domain/usecases/shared/company_usecase.dart';
import 'package:m_kemet/shared/domain/entities/candidate_entity.dart';

class GetCandidateDetailUseCase
    extends CompanyUseCase<CandidateEntity, String> {
  final CandidateRepository repository;

  const GetCandidateDetailUseCase(this.repository);

  @override
  Future<Either<CompanyFailure, CandidateEntity>> call(
    String params, {
    RequestCancellation? cancellation,
  }) => repository.getCandidateDetail(params, cancellation: cancellation);
}
