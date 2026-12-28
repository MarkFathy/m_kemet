import 'package:fpdart/fpdart.dart';
import 'package:m_kemet/features/onboarding/domain/entities/shared/onboarding_failure.dart';
import 'package:m_kemet/features/onboarding/domain/repositories/onboarding_repository.dart';

class IsOnboardingCompletedUseCase {
  final OnboardingRepository repository;

  const IsOnboardingCompletedUseCase(this.repository);

  Future<Either<OnboardingFailure, bool>> call() =>
      repository.isOnboardingCompleted();
}
