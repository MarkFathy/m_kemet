import 'package:fpdart/fpdart.dart';
import 'package:m_kemet/core/error/failure.dart';
import 'package:m_kemet/core/usecases/usecase.dart';
import 'package:m_kemet/features/candidate_search/domain/repositories/candidate_search_repository.dart';
import 'package:m_kemet/shared/domain/entities/profession_entity.dart';

class GetPopularProfessionsUseCase
    implements BaseUseCase<List<ProfessionEntity>, NoParams> {
  final CandidateSearchRepository repository;

  GetPopularProfessionsUseCase(this.repository);

  @override
  Future<Either<Failure, List<ProfessionEntity>>> call(NoParams params) =>
      repository.getPopularProfessions();
}
