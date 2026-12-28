import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:m_kemet/features/onboarding/domain/entities/onboarding/onboarding_slide_key.dart';

part 'onboarding_entity.freezed.dart';

@Freezed(toJson: false, fromJson: false)
abstract class OnboardingEntity with _$OnboardingEntity {
  const factory OnboardingEntity({
    required String imagePath,
    @Default('') String title,
    @Default('') String subTitle,
    OnboardingSlideKey? slideKey,
  }) = _OnboardingEntity;
}
