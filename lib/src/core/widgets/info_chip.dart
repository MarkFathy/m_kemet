import 'package:m_kemet/src/config/res/font_manager.dart';
import 'package:m_kemet/src/config/res/text_style_extensions.dart';
import 'package:m_kemet/src/core/extensions/sized_box_helper.dart';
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

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
    decoration: BoxDecoration(
      color: bgColor,
      borderRadius: BorderRadius.circular(8),
    ),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 13, color: textColor),
        4.szW,
        Flexible(
          child: Text(
            label,
            style: getTextStyle().w500.s11.copyWith(color: textColor),
          ),
        ),
      ],
    ),
  );
}
