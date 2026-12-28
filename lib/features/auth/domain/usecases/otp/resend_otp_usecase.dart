import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:m_kemet/core/error/failure.dart';
import 'package:m_kemet/features/auth/domain/repositories/auth_repository.dart';
import 'package:m_kemet/features/auth/domain/usecases/shared/auth_usecase.dart';

part 'resend_otp_usecase.freezed.dart';

@freezed
abstract class ResendOtpParams with _$ResendOtpParams {
  const factory ResendOtpParams({required String email}) = _ResendOtpParams;
}

class ResendOtpUseCase implements BaseUseCase<String, ResendOtpParams> {
  final AuthRepository repository;

  ResendOtpUseCase(this.repository);

  @override
  Future<Either<Failure, String>> call(ResendOtpParams params) =>
      repository.resendOtp(email: params.email);
}
