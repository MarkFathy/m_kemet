import 'package:fpdart/fpdart.dart';
import 'package:m_kemet/features/candidate_search/domain/entities/lookups/candidate_search_lookups_entity.dart';
import 'package:m_kemet/features/candidate_search/domain/entities/shared/candidate_search_failure.dart';
import 'package:m_kemet/features/candidate_search/domain/repositories/candidate_search_repository.dart';
import 'package:m_kemet/features/candidate_search/domain/usecases/shared/candidate_search_usecase.dart';

class GetCandidateSearchLookupsUseCase
    implements CandidateSearchNoParamsUseCase<CandidateSearchLookupsEntity> {
  final CandidateSearchRepository repository;

  const GetCandidateSearchLookupsUseCase(this.repository);

  void invalidateCache() => repository.invalidateLookupsCache();

  @override
  Future<Either<CandidateSearchFailure, CandidateSearchLookupsEntity>> call() =>
      repository.getLookups();
}
