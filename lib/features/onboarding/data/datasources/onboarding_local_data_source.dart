import 'package:m_kemet/features/onboarding/domain/entities/onboarding/onboarding_entity.dart';
import 'package:m_kemet/features/onboarding/domain/entities/onboarding/onboarding_slide_key.dart';
import 'package:m_kemet/gen/assets.gen.dart';
import 'package:shared_preferences/shared_preferences.dart';

abstract interface class OnboardingLocalDataSource {
  List<OnboardingEntity> getOnboardingPages();
  Future<void> setOnboardingCompleted();
  Future<bool> isOnboardingCompleted();
}

final class OnboardingLocalDataSourceImpl implements OnboardingLocalDataSource {
  final SharedPreferences sharedPreferences;
  static const String _onboardingKey = 'ONBOARDING_COMPLETED';

  OnboardingLocalDataSourceImpl(this.sharedPreferences);

  @override
  List<OnboardingEntity> getOnboardingPages() => [
    OnboardingEntity(
      slideKey: OnboardingSlideKey.discover,
      imagePath: Assets.pngs.onboarding1.path,
    ),
    OnboardingEntity(
      slideKey: OnboardingSlideKey.showcase,
      imagePath: Assets.pngs.onboarding2.path,
    ),
    OnboardingEntity(
      slideKey: OnboardingSlideKey.connect,
      imagePath: Assets.pngs.onboarding3.path,
    ),
  ];

  @override
  Future<void> setOnboardingCompleted() async {
    await sharedPreferences.setBool(_onboardingKey, true);
  }

  @override
  Future<bool> isOnboardingCompleted() async =>
      sharedPreferences.getBool(_onboardingKey) ?? false;
}
