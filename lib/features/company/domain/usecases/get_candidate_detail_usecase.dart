import 'package:fpdart/fpdart.dart';
import 'package:m_kemet/core/error/failure.dart';
import 'package:m_kemet/core/usecases/usecase.dart';
import 'package:m_kemet/features/company/domain/repositories/candidate_repository.dart';
import 'package:m_kemet/shared/domain/entities/candidate_entity.dart';

class GetCandidateDetailUseCase extends BaseUseCase<CandidateEntity, String> {
  final CandidateRepository repository;

  GetCandidateDetailUseCase(this.repository);

  @override
  Future<Either<Failure, CandidateEntity>> call(String candidateId) async =>
      repository.getCandidateDetail(candidateId);
}
