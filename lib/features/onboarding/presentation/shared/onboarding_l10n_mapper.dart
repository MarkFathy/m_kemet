import 'package:m_kemet/features/onboarding/domain/entities/onboarding/onboarding_entity.dart';
import 'package:m_kemet/features/onboarding/domain/entities/onboarding/onboarding_slide_key.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:material_ui/material_ui.dart';

extension OnboardingEntityL10n on OnboardingEntity {
  String localizedTitle(BuildContext context) {
    if (title.isNotEmpty) return title;
    final s = S.of(context);
    return switch (slideKey) {
      OnboardingSlideKey.discover => s.onboardingTitle1,
      OnboardingSlideKey.showcase => s.onboardingTitle2,
      OnboardingSlideKey.connect => s.onboardingTitle3,
      null => '',
    };
  }

  String localizedSubTitle(BuildContext context) {
    if (subTitle.isNotEmpty) return subTitle;
    final s = S.of(context);
    return switch (slideKey) {
      OnboardingSlideKey.discover => s.onboardingSubTitle1,
      OnboardingSlideKey.showcase => s.onboardingSubTitle2,
      OnboardingSlideKey.connect => s.onboardingSubTitle3,
      null => '',
    };
  }
}
