import 'package:m_kemet/core/extensions/context_extension.dart';
import 'package:material_ui/material_ui.dart';

/// A colored dot-indicator + label pill, used to show status across the app.
///
/// Usage:
/// ```dart
/// StatusBadge(
///   label: S.of(context).statusApproved,
///   color: AppColors.successGreen,
///   bgColor: AppColors.successBg,
/// )
/// ```
class StatusBadge extends StatelessWidget {
  final String label;

  /// Text and dot color.
  final Color color;

  /// Pill background color.
  final Color bgColor;

  final TextStyle? textStyle;

  const StatusBadge({
    super.key,
    required this.label,
    required this.color,
    required this.bgColor,
    this.textStyle,
  });

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
    decoration: BoxDecoration(
      color: bgColor,
      borderRadius: BorderRadius.circular(20),
    ),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      spacing: 8,
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        Flexible(
          child: Text(
            label,
            overflow: TextOverflow.ellipsis,
            style: (textStyle ?? context.textTheme.labelLarge)?.copyWith(
              color: color,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ],
    ),
  );
}
