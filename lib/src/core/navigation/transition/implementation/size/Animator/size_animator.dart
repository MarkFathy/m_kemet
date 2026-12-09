import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:m_kemet/src/core/navigation/constants/imports_constants.dart';
import 'package:m_kemet/src/core/navigation/helper/Interfaces/helper_imports.dart';
import 'package:m_kemet/src/core/navigation/transition/implementation/size/Option/size_animation_option.dart';
import 'package:material_ui/material_ui.dart';

class SizeAnimator extends Animator<double>
    implements CurveBehaviour, TweenBehaviour<double> {
  final SizeAnimationOptions options;

  SizeAnimator(this.options);

  @override
  CurvedAnimation setCurveAnimation(Animation<double> animation) =>
      CurvedAnimation(
        parent: animation,
        curve: options.curve ?? RouterConstants.transitionCurve,
        reverseCurve:
            options.reverseCurve ?? RouterConstants.reverseTransitionCurve,
      );

  @override
  Tween<double> setTween() =>
      Tween<double>(begin: options.begin, end: options.end);

  @override
  Animation<double> animator(Animation<double> animation) =>
      setTween().animate(setCurveAnimation(animation));
}
