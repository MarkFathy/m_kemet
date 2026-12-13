import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:m_kemet/src/core/error/failure.dart';

part 'usecase.freezed.dart';

abstract class BaseUseCase<T, Params> {
  Future<Either<Failure, T>> call(Params params);
}

abstract class BaseUseCaseNoParams<T> {
  Future<Either<Failure, T>> call();
}

@freezed
abstract class NoParams with _$NoParams {
  const factory NoParams() = _NoParams;
}
