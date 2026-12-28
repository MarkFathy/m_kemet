import 'package:m_kemet/core/extensions/context_extension.dart';
import 'package:m_kemet/core/theme/app_sizes.dart';
import 'package:material_ui/material_ui.dart';

class FilterOptionChip extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;
  final bool isExpanded;

  const FilterOptionChip({
    required this.label,
    required this.isSelected,
    required this.onTap,
    super.key,
    this.isExpanded = false,
  });

  @override
  Widget build(BuildContext context) {
    final chip = InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppCircular.r8),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        alignment: isExpanded ? Alignment.center : null,
        padding: EdgeInsets.symmetric(
          horizontal: isExpanded ? 6 : 14,
          vertical: isExpanded ? 10 : 8,
        ),
        decoration: BoxDecoration(
          color: isSelected
              ? context.colors.primary
              : context.colors.surfaceContainerLow,
          borderRadius: BorderRadius.circular(AppCircular.r8),
          border: Border.all(
            color: isSelected ? context.colors.primary : context.colors.outline,
          ),
        ),
        child: Text(
          label,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: context.textTheme.labelLarge?.copyWith(
            color: isSelected
                ? context.colors.onPrimary
                : context.colors.primary,
            fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
          ),
        ),
      ),
    );

    if (isExpanded) {
      return Expanded(child: chip);
    }
    return chip;
  }
}
