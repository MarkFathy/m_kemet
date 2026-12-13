import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:m_kemet/src/core/error/failure.dart';
import 'package:m_kemet/src/core/usecases/usecase.dart';
import 'package:m_kemet/src/features/auth/domain/entities/auth_entity.dart';
import 'package:m_kemet/src/features/auth/domain/repositories/auth_repository.dart';
import 'package:m_kemet/src/features/user_type_selection/domain/entities/user_type.dart';

part 'verify_otp_usecase.freezed.dart';

@freezed
abstract class VerifyOtpParams with _$VerifyOtpParams {
  const factory VerifyOtpParams({
    required String email,
    required String code,
    UserType? expectedUserType,
  }) = _VerifyOtpParams;
}

class VerifyOtpUseCase implements BaseUseCase<AuthEntity, VerifyOtpParams> {
  final AuthRepository repository;

  VerifyOtpUseCase(this.repository);

  @override
  Future<Either<Failure, AuthEntity>> call(VerifyOtpParams params) =>
      repository.verifyOtp(
        email: params.email,
        code: params.code,
        expectedUserType: params.expectedUserType,
      );
}
