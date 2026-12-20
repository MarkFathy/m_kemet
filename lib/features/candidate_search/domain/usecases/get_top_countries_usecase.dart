import 'package:fpdart/fpdart.dart';
import 'package:m_kemet/core/error/failure.dart';
import 'package:m_kemet/core/usecases/usecase.dart';
import 'package:m_kemet/features/candidate_search/domain/repositories/candidate_search_repository.dart';
import 'package:m_kemet/shared/domain/entities/country_entity.dart';

class GetTopCountriesUseCase
    implements BaseUseCase<List<CountryEntity>, NoParams> {
  final CandidateSearchRepository repository;

  GetTopCountriesUseCase(this.repository);

  @override
  Future<Either<Failure, List<CountryEntity>>> call(NoParams params) =>
      repository.getTopCountries();
}
