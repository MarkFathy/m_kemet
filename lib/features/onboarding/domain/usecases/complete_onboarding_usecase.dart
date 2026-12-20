import 'package:fpdart/fpdart.dart';
import 'package:m_kemet/core/error/failure.dart';
import 'package:m_kemet/core/usecases/usecase.dart';
import 'package:m_kemet/features/onboarding/domain/repositories/onboarding_repository.dart';

class CompleteOnboardingUseCase extends BaseUseCaseNoParams<void> {
  final OnboardingRepository repository;

  CompleteOnboardingUseCase(this.repository);

  @override
  Future<Either<Failure, void>> call() async =>
      repository.setOnboardingCompleted();
}
