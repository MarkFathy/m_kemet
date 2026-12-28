import 'package:m_kemet/core/theme/color_manager.dart';
import 'package:material_ui/material_ui.dart';

/// Semantic status colors exposed via `context.statusColors`.
///
/// Material 3's [ColorScheme] covers brand, surface, outline and error roles,
/// while success and warning states live in this theme extension so the whole
/// app reads every color from `Theme.of(context)`.
@immutable
class AppStatusColors extends ThemeExtension<AppStatusColors> {
  const AppStatusColors({
    required this.success,
    required this.successContainer,
    required this.warning,
    required this.warningContainer,
    this.maleContainer = AppColors.maleBg,
    this.female = AppColors.femaleAccent,
    this.femaleContainer = AppColors.femaleBg,
  });

  final Color success;
  final Color successContainer;
  final Color warning;
  final Color warningContainer;
  final Color maleContainer;
  final Color female;
  final Color femaleContainer;

  static const AppStatusColors light = AppStatusColors(
    success: AppColors.successGreen,
    successContainer: AppColors.successBg,
    warning: AppColors.warningAmber,
    warningContainer: AppColors.warningBg,
  );

  @override
  AppStatusColors copyWith({
    Color? success,
    Color? successContainer,
    Color? warning,
    Color? warningContainer,
    Color? maleContainer,
    Color? female,
    Color? femaleContainer,
  }) => AppStatusColors(
    success: success ?? this.success,
    successContainer: successContainer ?? this.successContainer,
    warning: warning ?? this.warning,
    warningContainer: warningContainer ?? this.warningContainer,
    maleContainer: maleContainer ?? this.maleContainer,
    female: female ?? this.female,
    femaleContainer: femaleContainer ?? this.femaleContainer,
  );

  @override
  AppStatusColors lerp(ThemeExtension<AppStatusColors>? other, double t) {
    if (other is! AppStatusColors) return this;
    return AppStatusColors(
      success: Color.lerp(success, other.success, t) ?? success,
      successContainer:
          Color.lerp(successContainer, other.successContainer, t) ??
          successContainer,
      warning: Color.lerp(warning, other.warning, t) ?? warning,
      warningContainer:
          Color.lerp(warningContainer, other.warningContainer, t) ??
          warningContainer,
      maleContainer:
          Color.lerp(maleContainer, other.maleContainer, t) ?? maleContainer,
      female: Color.lerp(female, other.female, t) ?? female,
      femaleContainer:
          Color.lerp(femaleContainer, other.femaleContainer, t) ??
          femaleContainer,
    );
  }
}
