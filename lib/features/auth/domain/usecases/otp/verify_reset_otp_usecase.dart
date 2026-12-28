import 'package:fpdart/fpdart.dart';
import 'package:m_kemet/core/error/failure.dart';
import 'package:m_kemet/features/auth/domain/repositories/auth_repository.dart';
import 'package:m_kemet/features/auth/domain/usecases/otp/verify_otp_usecase.dart';
import 'package:m_kemet/features/auth/domain/usecases/shared/auth_usecase.dart';

class VerifyResetOtpUseCase implements BaseUseCase<String, VerifyOtpParams> {
  final AuthRepository repository;

  VerifyResetOtpUseCase(this.repository);

  @override
  Future<Either<Failure, String>> call(VerifyOtpParams params) =>
      repository.verifyResetOtp(email: params.email, code: params.code);
}
