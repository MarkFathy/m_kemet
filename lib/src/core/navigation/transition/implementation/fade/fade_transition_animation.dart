import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:m_kemet/src/core/navigation/transition/factory/transition_creator.dart';
import 'package:m_kemet/src/core/navigation/transition/implementation/fade/Animator/fade_animator.dart';
import 'package:m_kemet/src/core/navigation/transition/implementation/fade/Option/fade_animation_option.dart';
import 'package:material_ui/material_ui.dart';

class FadeTransitionAnimation implements TransitionCreator {
  final FadeAnimationOptions options;

  const FadeTransitionAnimation({required this.options});

  @override
  Widget animate(
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) => FadeTransition(
    opacity: FadeAnimator(options).animator(animation),
    child: child,
  );
}
