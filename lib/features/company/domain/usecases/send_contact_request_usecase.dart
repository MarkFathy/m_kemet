import 'package:fpdart/fpdart.dart';
import 'package:m_kemet/core/error/failure.dart';
import 'package:m_kemet/core/usecases/usecase.dart';
import 'package:m_kemet/features/company/domain/repositories/candidate_repository.dart';

class SendContactRequestUseCase
    extends BaseUseCase<Map<String, dynamic>, String> {
  final CandidateRepository repository;

  SendContactRequestUseCase(this.repository);

  @override
  Future<Either<Failure, Map<String, dynamic>>> call(
    String candidateId,
  ) async => repository.sendContactRequest(candidateId);
}
