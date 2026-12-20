sealed class OnboardingEvent {
  const OnboardingEvent();
}

class OnboardingLoadRequested extends OnboardingEvent {
  const OnboardingLoadRequested();
}

class OnboardingPageChanged extends OnboardingEvent {
  const OnboardingPageChanged(this.index);
  final int index;
}

class OnboardingFinished extends OnboardingEvent {
  const OnboardingFinished();
}
