import 'package:fpdart/fpdart.dart';
import 'package:m_kemet/core/error/failure.dart';

abstract class BaseUseCase<T, Params> {
  Future<Either<Failure, T>> call(Params params);
}

abstract class BaseUseCaseNoParams<T> {
  Future<Either<Failure, T>> call();
}
