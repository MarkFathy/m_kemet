import 'package:fpdart/fpdart.dart';
import 'package:m_kemet/core/error/failure.dart';
import 'package:m_kemet/core/usecases/usecase.dart';
import 'package:m_kemet/features/auth/domain/repositories/auth_repository.dart';

class DeleteAccountUseCase implements BaseUseCaseNoParams<void> {
  final AuthRepository repository;

  DeleteAccountUseCase(this.repository);

  @override
  Future<Either<Failure, void>> call() => repository.deleteAccount();
}
