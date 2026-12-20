import 'package:freezed_annotation/freezed_annotation.dart';

part 'onboarding_entity.freezed.dart';

@freezed
abstract class OnboardingEntity with _$OnboardingEntity {
  const factory OnboardingEntity({
    required String title,
    required String subTitle,
    required String imagePath,
  }) = _OnboardingEntity;
}
