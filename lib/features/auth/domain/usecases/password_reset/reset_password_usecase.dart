import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:m_kemet/core/error/failure.dart';
import 'package:m_kemet/features/auth/domain/repositories/auth_repository.dart';
import 'package:m_kemet/features/auth/domain/usecases/shared/auth_usecase.dart';

part 'reset_password_usecase.freezed.dart';

@freezed
abstract class ResetPasswordParams with _$ResetPasswordParams {
  const factory ResetPasswordParams({
    required String email,
    required String code,
    required String password,
    required String passwordConfirmation,
  }) = _ResetPasswordParams;
}

class ResetPasswordUseCase implements BaseUseCase<String, ResetPasswordParams> {
  final AuthRepository repository;

  ResetPasswordUseCase(this.repository);

  @override
  Future<Either<Failure, String>> call(ResetPasswordParams params) =>
      repository.resetPassword(
        email: params.email,
        code: params.code,
        password: params.password,
        passwordConfirmation: params.passwordConfirmation,
      );
}
