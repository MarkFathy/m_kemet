import 'package:fpdart/fpdart.dart';
import 'package:m_kemet/core/error/failure.dart';
import 'package:m_kemet/features/auth/domain/entities/lookups/gender_entity.dart';
import 'package:m_kemet/features/auth/domain/repositories/auth_repository.dart';

class GetGendersUseCase {
  final AuthRepository repository;

  GetGendersUseCase(this.repository);

  Future<Either<Failure, List<GenderEntity>>> call() =>
      repository.fetchGenders();
}
