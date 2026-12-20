import 'package:fpdart/fpdart.dart';
import 'package:m_kemet/core/error/failure.dart';
import 'package:m_kemet/features/auth/domain/repositories/auth_repository.dart';
import 'package:m_kemet/shared/domain/entities/country_entity.dart';

class GetCountriesUseCase {
  final AuthRepository repository;

  GetCountriesUseCase(this.repository);

  Future<Either<Failure, List<CountryEntity>>> call() =>
      repository.fetchCountries();
}
