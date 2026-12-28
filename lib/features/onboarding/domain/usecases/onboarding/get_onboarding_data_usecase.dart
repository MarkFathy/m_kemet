import 'package:fpdart/fpdart.dart';
import 'package:m_kemet/features/onboarding/domain/entities/onboarding/onboarding_entity.dart';
import 'package:m_kemet/features/onboarding/domain/entities/shared/onboarding_failure.dart';
import 'package:m_kemet/features/onboarding/domain/repositories/onboarding_repository.dart';

class GetOnboardingDataUseCase {
  final OnboardingRepository repository;

  const GetOnboardingDataUseCase(this.repository);

  Future<Either<OnboardingFailure, List<OnboardingEntity>>> call() =>
      repository.getOnboardingData();
}
