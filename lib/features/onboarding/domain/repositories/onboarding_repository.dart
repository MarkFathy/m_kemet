import 'package:fpdart/fpdart.dart';
import 'package:m_kemet/features/onboarding/domain/entities/onboarding/onboarding_entity.dart';
import 'package:m_kemet/features/onboarding/domain/entities/shared/onboarding_failure.dart';

abstract interface class OnboardingRepository {
  Future<Either<OnboardingFailure, List<OnboardingEntity>>> getOnboardingData();
  Future<Either<OnboardingFailure, void>> setOnboardingCompleted();
  Future<Either<OnboardingFailure, bool>> isOnboardingCompleted();
}
