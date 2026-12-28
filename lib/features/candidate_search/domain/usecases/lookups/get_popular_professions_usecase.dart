import 'package:fpdart/fpdart.dart';
import 'package:m_kemet/features/candidate_search/domain/entities/shared/candidate_search_failure.dart';
import 'package:m_kemet/features/candidate_search/domain/repositories/candidate_search_repository.dart';
import 'package:m_kemet/features/candidate_search/domain/usecases/shared/candidate_search_usecase.dart';
import 'package:m_kemet/shared/domain/entities/profession_entity.dart';

class GetPopularProfessionsUseCase
    implements CandidateSearchNoParamsUseCase<List<ProfessionEntity>> {
  final CandidateSearchRepository repository;

  const GetPopularProfessionsUseCase(this.repository);

  @override
  Future<Either<CandidateSearchFailure, List<ProfessionEntity>>> call() =>
      repository.getPopularProfessions();
}
