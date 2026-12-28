import 'package:fpdart/fpdart.dart';
import 'package:m_kemet/features/onboarding/data/datasources/onboarding_local_data_source.dart';
import 'package:m_kemet/features/onboarding/domain/entities/onboarding/onboarding_entity.dart';
import 'package:m_kemet/features/onboarding/domain/entities/shared/onboarding_failure.dart';
import 'package:m_kemet/features/onboarding/domain/repositories/onboarding_repository.dart';

final class OnboardingRepositoryImpl implements OnboardingRepository {
  final OnboardingLocalDataSource localDataSource;

  OnboardingRepositoryImpl(this.localDataSource);

  @override
  Future<Either<OnboardingFailure, List<OnboardingEntity>>>
  getOnboardingData() async {
    try {
      return Right(localDataSource.getOnboardingPages());
    } on Object {
      return const Left(OnboardingFailure.storage());
    }
  }

  @override
  Future<Either<OnboardingFailure, void>> setOnboardingCompleted() async {
    try {
      await localDataSource.setOnboardingCompleted();
      return const Right(null);
    } on Object {
      return const Left(OnboardingFailure.storage());
    }
  }

  @override
  Future<Either<OnboardingFailure, bool>> isOnboardingCompleted() async {
    try {
      final result = await localDataSource.isOnboardingCompleted();
      return Right(result);
    } on Object {
      return const Left(OnboardingFailure.storage());
    }
  }
}
