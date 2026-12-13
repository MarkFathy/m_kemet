import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:m_kemet/src/core/error/failure.dart';
import 'package:m_kemet/src/core/usecases/usecase.dart';
import 'package:m_kemet/src/features/auth/domain/repositories/auth_repository.dart';

part 'forgot_password_usecase.freezed.dart';

@freezed
abstract class ForgotPasswordParams with _$ForgotPasswordParams {
  const factory ForgotPasswordParams({required String email}) =
      _ForgotPasswordParams;
}

class ForgotPasswordUseCase
    implements BaseUseCase<String, ForgotPasswordParams> {
  final AuthRepository repository;

  ForgotPasswordUseCase(this.repository);

  @override
  Future<Either<Failure, String>> call(ForgotPasswordParams params) =>
      repository.forgotPassword(email: params.email);
}
