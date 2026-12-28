import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:m_kemet/features/onboarding/domain/entities/onboarding/onboarding_entity.dart';

part 'onboarding_state.freezed.dart';

@freezed
abstract class OnboardingState with _$OnboardingState {
  const factory OnboardingState({
    @Default(<OnboardingEntity>[]) List<OnboardingEntity> pages,
    @Default(0) int currentPage,
    @Default(false) bool isLastPage,
    @Default(false) bool isCompleted,
  }) = _OnboardingState;
}
