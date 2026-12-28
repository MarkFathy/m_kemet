import 'package:fpdart/fpdart.dart';
import 'package:m_kemet/features/candidate_search/domain/entities/shared/candidate_search_failure.dart';
import 'package:m_kemet/features/candidate_search/domain/repositories/candidate_search_repository.dart';
import 'package:m_kemet/features/candidate_search/domain/usecases/shared/candidate_search_usecase.dart';
import 'package:m_kemet/shared/domain/entities/country_entity.dart';

class GetTopCountriesUseCase
    implements CandidateSearchNoParamsUseCase<List<CountryEntity>> {
  final CandidateSearchRepository repository;

  const GetTopCountriesUseCase(this.repository);

  @override
  Future<Either<CandidateSearchFailure, List<CountryEntity>>> call() =>
      repository.getTopCountries();
}
