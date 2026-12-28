import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:m_kemet/core/error/failure.dart';
import 'package:m_kemet/features/auth/domain/entities/auth/auth_entity.dart';
import 'package:m_kemet/features/auth/domain/repositories/auth_repository.dart';
import 'package:m_kemet/features/auth/domain/usecases/shared/auth_usecase.dart';
import 'package:m_kemet/features/user_type_selection/domain/entities/user_type/user_type.dart';

part 'login_usecase.freezed.dart';

@freezed
abstract class LoginParams with _$LoginParams {
  const factory LoginParams({
    required String email,
    required String password,
    UserType? expectedUserType,
  }) = _LoginParams;
}

class LoginUseCase implements BaseUseCase<AuthEntity, LoginParams> {
  final AuthRepository repository;

  LoginUseCase(this.repository);

  @override
  Future<Either<Failure, AuthEntity>> call(LoginParams params) =>
      repository.login(
        email: params.email,
        password: params.password,
        expectedUserType: params.expectedUserType,
      );
}
