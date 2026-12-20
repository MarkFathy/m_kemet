import 'package:m_kemet/src/core/extensions/context_extension.dart';
import 'package:material_ui/material_ui.dart';

/// A compact icon + label chip with configurable colors.
///
/// Used in candidate cards, filter chips, and detail screens.
///
/// Usage:
/// ```dart
/// InfoChip(
///   icon: Icons.location_on_outlined,
///   label: 'مصر',
///   bgColor: AppColors.chipBg,
///   textColor: AppColors.darkNavy,
/// )
/// ```
class InfoChip extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color bgColor;
  final Color textColor;

  const InfoChip({
    super.key,
    required this.icon,
    required this.label,
    required this.bgColor,
    required this.textColor,
  });

  static const BorderRadius _borderRadius = BorderRadius.all(
    Radius.circular(8),
  );
  static const EdgeInsets _padding = EdgeInsets.symmetric(
    horizontal: 8,
    vertical: 4,
  );
  static const SizedBox _iconGap = SizedBox(width: 4);

  @override
  Widget build(BuildContext context) => Container(
    padding: _padding,
    decoration: BoxDecoration(color: bgColor, borderRadius: _borderRadius),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 13, color: textColor),
        _iconGap,
        Flexible(
          child: Text(
            label,
            style: context.textTheme.labelSmall?.copyWith(
              color: textColor,
              fontWeight: FontWeight.w500,
              height: 1.35,
            ),
          ),
        ),
      ],
    ),
  );
}
