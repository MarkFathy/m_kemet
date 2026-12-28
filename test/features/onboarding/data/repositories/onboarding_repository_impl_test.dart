import 'package:flutter_test/flutter_test.dart';
import 'package:m_kemet/features/onboarding/data/datasources/onboarding_local_data_source.dart';
import 'package:m_kemet/features/onboarding/data/repositories/onboarding_repository_impl.dart';
import 'package:m_kemet/features/onboarding/domain/entities/onboarding/onboarding_entity.dart';
import 'package:mocktail/mocktail.dart';

class _MockLocal extends Mock implements OnboardingLocalDataSource {}

void main() {
  late _MockLocal local;
  late OnboardingRepositoryImpl repo;

  setUp(() {
    local = _MockLocal();
    repo = OnboardingRepositoryImpl(local);
  });

  group('OnboardingRepositoryImpl', () {
    test(
      'getOnboardingData returns pages and maps exceptions to Left',
      () async {
        const page = OnboardingEntity(
          title: 'Welcome',
          subTitle: 'Desc',
          imagePath: 'assets/pngs/onboarding1.png',
        );
        when(() => local.getOnboardingPages()).thenReturn([page]);

        final ok = await repo.getOnboardingData();
        expect(ok.getOrElse((_) => []), [page]);

        when(() => local.getOnboardingPages()).thenThrow(Exception('boom'));
        final err = await repo.getOnboardingData();
        expect(err.isLeft(), isTrue);
      },
    );

    test(
      'setOnboardingCompleted and isOnboardingCompleted delegate to localDataSource',
      () async {
        when(() => local.setOnboardingCompleted()).thenAnswer((_) async {});
        when(() => local.isOnboardingCompleted()).thenAnswer((_) async => true);

        expect((await repo.setOnboardingCompleted()).isRight(), isTrue);
        expect(
          (await repo.isOnboardingCompleted()).getOrElse((_) => false),
          isTrue,
        );
      },
    );
  });
}
