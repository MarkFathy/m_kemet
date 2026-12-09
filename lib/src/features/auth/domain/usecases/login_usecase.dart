import 'package:dartz/dartz.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:m_kemet/src/core/error/failure.dart';
import 'package:m_kemet/src/core/usecases/usecase.dart';
import 'package:m_kemet/src/features/auth/domain/entities/auth_entity.dart';
import 'package:m_kemet/src/features/auth/domain/repositories/auth_repository.dart';
import 'package:m_kemet/src/features/user_type_selection/domain/entities/user_type.dart';

part 'login_usecase.freezed.dart';

@freezed
abstract class LoginParams with _$LoginParams {
  const factory LoginParams({
    required String phone,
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
        /* email: params.email, */
        phone: params.phone,
        password: params.password,
        expectedUserType: params.expectedUserType,
      );
}
