import 'package:fpdart/fpdart.dart';
import 'package:m_kemet/features/onboarding/domain/entities/shared/onboarding_failure.dart';
import 'package:m_kemet/features/onboarding/domain/repositories/onboarding_repository.dart';

class CompleteOnboardingUseCase {
  final OnboardingRepository repository;

  const CompleteOnboardingUseCase(this.repository);

  Future<Either<OnboardingFailure, void>> call() =>
      repository.setOnboardingCompleted();
}
