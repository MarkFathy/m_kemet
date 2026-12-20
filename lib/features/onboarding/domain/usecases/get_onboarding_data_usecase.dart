import 'package:fpdart/fpdart.dart';
import 'package:m_kemet/core/error/failure.dart';
import 'package:m_kemet/core/usecases/usecase.dart';
import 'package:m_kemet/features/onboarding/domain/entities/onboarding_entity.dart';
import 'package:m_kemet/features/onboarding/domain/repositories/onboarding_repository.dart';

class GetOnboardingDataUseCase
    extends BaseUseCaseNoParams<List<OnboardingEntity>> {
  final OnboardingRepository repository;

  GetOnboardingDataUseCase(this.repository);

  @override
  Future<Either<Failure, List<OnboardingEntity>>> call() async =>
      repository.getOnboardingData();
}
