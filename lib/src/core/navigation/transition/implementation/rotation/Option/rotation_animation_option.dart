import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:m_kemet/src/core/navigation/helper/Interfaces/helper_imports.dart';
import 'package:material_ui/material_ui.dart';

class RotationAnimationOptions extends AnimationOption {
  final double begin;
  final double end;
  final Alignment alignment;
  final FilterQuality? filterQuality;
  const RotationAnimationOptions({
    this.begin = 0.0,
    this.end = 1.0,
    this.alignment = Alignment.center,
    this.filterQuality,
    super.duration,
    super.curve,
    super.reverseCurve,
    super.reverseDuration,
    super.secondaryTransition,
  });
}
