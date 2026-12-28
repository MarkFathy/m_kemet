import 'package:freezed_annotation/freezed_annotation.dart';

part 'onboarding_failure.freezed.dart';

@freezed
sealed class OnboardingFailure with _$OnboardingFailure {
  const factory OnboardingFailure.storage({String? message}) =
      StorageOnboardingFailure;
}
