import 'package:m_kemet/src/config/res/app_sizes.dart';
import 'package:m_kemet/src/config/res/color_manager.dart';
import 'package:m_kemet/src/core/extensions/context_extension.dart';
import 'package:m_kemet/src/core/widgets/app_progress_indicator.dart';
import 'package:material_ui/material_ui.dart';

class CustomButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final double? width;
  final double? height;
  final BorderRadius? borderRadius;
  final TextStyle? textStyle;
  final Color? backgroundColor;
  final bool isLoading;

  const CustomButton({
    required this.text,
    required this.onPressed,
    super.key,
    this.width,
    this.height,
    this.borderRadius,
    this.textStyle,
    this.backgroundColor,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    final finalRadius = borderRadius ?? BorderRadius.circular(AppCircular.r8);
    final isDisabled = onPressed == null && !isLoading;
    final buttonColor = isDisabled
        ? AppColors.borderGrey
        : (backgroundColor ?? context.colors.primary);

    return ConstrainedBox(
      constraints: BoxConstraints(
        minWidth: width ?? double.infinity,
        maxWidth: width ?? double.infinity,
        minHeight: height ?? AppSize.sH48,
      ),
      child: ElevatedButton(
        onPressed: isLoading ? null : onPressed,
        style: ElevatedButton.styleFrom(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          backgroundColor: buttonColor,
          disabledBackgroundColor: AppColors.borderGrey,
          shadowColor: Colors.transparent,
          elevation: 0,
          shape: RoundedRectangleBorder(borderRadius: finalRadius),
        ),
        child: Container(
          alignment: Alignment.center,
          child: isLoading
              ? AppProgressIndicator.small(
                  size: 24,
                  strokeWidth: 2.5,
                  color: AppColors.whiteColor,
                )
              : Text(
                  text,
                  textAlign: TextAlign.center,
                  style:
                      textStyle ??
                      context.textTheme.titleMedium?.copyWith(
                        color: isDisabled
                            ? AppColors.greyColor
                            : AppColors.whiteColor,
                        fontWeight: FontWeight.w700,
                        fontSize: 16,
                      ),
                ),
        ),
      ),
    );
  }
}
