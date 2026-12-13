import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:m_kemet/src/core/error/failure.dart';
import 'package:m_kemet/src/core/usecases/usecase.dart';
import 'package:m_kemet/src/features/auth/domain/entities/auth_entity.dart';
import 'package:m_kemet/src/features/auth/domain/repositories/auth_repository.dart';

part 'register_company_usecase.freezed.dart';

@freezed
abstract class RegisterCompanyParams with _$RegisterCompanyParams {
  const factory RegisterCompanyParams({
    required String name,
    required String email,
    required String password,
    required String passwordConfirmation,
    String? phone,
  }) = _RegisterCompanyParams;
}

class RegisterCompanyUseCase
    implements BaseUseCase<AuthEntity, RegisterCompanyParams> {
  final AuthRepository repository;

  RegisterCompanyUseCase(this.repository);

  @override
  Future<Either<Failure, AuthEntity>> call(RegisterCompanyParams params) =>
      repository.registerCompany(
        name: params.name,
        phone: params.phone,
        email: params.email,
        password: params.password,
        passwordConfirmation: params.passwordConfirmation,
      );
}
