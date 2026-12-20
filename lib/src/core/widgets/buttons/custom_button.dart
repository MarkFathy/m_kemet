import 'package:m_kemet/src/core/extensions/context_extension.dart';
import 'package:m_kemet/src/core/theme/app_sizes.dart';
import 'package:m_kemet/src/core/widgets/feedback/app_progress_indicator.dart';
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
    final isDisabled = onPressed == null && !isLoading;
    final buttonColor = isDisabled
        ? context.colors.outline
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
          disabledBackgroundColor: context.colors.outline,
          shape: borderRadius != null
              ? RoundedRectangleBorder(borderRadius: borderRadius!)
              : null,
        ),
        child: isLoading
            ? AppProgressIndicator.small(
                size: 24,
                strokeWidth: 2.5,
                color: context.colors.onPrimary,
              )
            : Text(
                text,
                textAlign: TextAlign.center,
                style:
                    textStyle ??
                    context.textTheme.titleMedium?.copyWith(
                      color: isDisabled
                          ? context.colors.onSurfaceVariant
                          : context.colors.onPrimary,
                      fontWeight: FontWeight.w700,
                    ),
              ),
      ),
    );
  }
}
