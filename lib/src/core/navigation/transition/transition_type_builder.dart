part of 'imports_transition_builder.dart';

class TransitionTypeBuilder {
  static TransitionCreator create({
    required TransitionType type,
    AnimationOption? options,
  }) {
    switch (type) {
      case TransitionType.slide:
        final slideOptions = options as SlideAnimationOptions?;
        return SlideTransitionAnimation(
          options: slideOptions ?? const SlideAnimationOptions(),
        );
      case TransitionType.fade:
        final fadeOptions = options as FadeAnimationOptions?;
        return FadeTransitionAnimation(
          options: fadeOptions ?? const FadeAnimationOptions(),
        );
    }
  }
}
