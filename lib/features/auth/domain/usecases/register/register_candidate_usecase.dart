import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:m_kemet/core/error/failure.dart';
import 'package:m_kemet/features/auth/domain/entities/auth/auth_entity.dart';
import 'package:m_kemet/features/auth/domain/repositories/auth_repository.dart';
import 'package:m_kemet/features/auth/domain/usecases/shared/auth_usecase.dart';

part 'register_candidate_usecase.freezed.dart';

@freezed
abstract class RegisterCandidateParams with _$RegisterCandidateParams {
  const factory RegisterCandidateParams({
    required String name,
    required String email,
    required String password,
    required String passwordConfirmation,
    required int currentCountryId,
    required String birthDate,
    required int genderId,
    String? phone,
  }) = _RegisterCandidateParams;
}

class RegisterCandidateUseCase
    implements BaseUseCase<AuthEntity, RegisterCandidateParams> {
  final AuthRepository repository;

  RegisterCandidateUseCase(this.repository);

  @override
  Future<Either<Failure, AuthEntity>> call(RegisterCandidateParams params) =>
      repository.registerCandidate(
        name: params.name,
        email: params.email,
        phone: params.phone,
        password: params.password,
        passwordConfirmation: params.passwordConfirmation,
        currentCountryId: params.currentCountryId,
        birthDate: params.birthDate,
        genderId: params.genderId,
      );
}
