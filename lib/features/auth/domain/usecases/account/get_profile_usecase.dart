import 'package:fpdart/fpdart.dart';
import 'package:m_kemet/core/error/failure.dart';
import 'package:m_kemet/features/auth/domain/entities/auth/user_entity.dart';
import 'package:m_kemet/features/auth/domain/repositories/auth_repository.dart';
import 'package:m_kemet/features/auth/domain/usecases/shared/auth_usecase.dart';

class GetProfileUseCase implements BaseUseCaseNoParams<UserEntity> {
  final AuthRepository repository;

  GetProfileUseCase(this.repository);

  @override
  Future<Either<Failure, UserEntity>> call() => repository.getProfile();
}
