import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:m_kemet/core/error/failure.dart';
import 'package:m_kemet/features/auth/domain/entities/auth/auth_entity.dart';
import 'package:m_kemet/features/auth/domain/repositories/auth_repository.dart';
import 'package:m_kemet/features/auth/domain/usecases/shared/auth_usecase.dart';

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
