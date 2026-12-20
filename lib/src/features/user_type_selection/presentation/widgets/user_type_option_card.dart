import 'package:m_kemet/src/core/extensions/context_extension.dart';
import 'package:m_kemet/src/core/extensions/sized_box_helper.dart';
import 'package:m_kemet/src/core/theme/app_sizes.dart';
import 'package:m_kemet/src/core/theme/color_manager.dart';
import 'package:material_ui/material_ui.dart';

class UserTypeOptionCard extends StatelessWidget {
  final bool isSelected;
  final VoidCallback onTap;
  final Widget iconWidget;
  final Color iconContainerColor;
  final String title;
  final String description;
  final List<String> features;
  final List<IconData> featureIcons;

  const UserTypeOptionCard({
    required this.isSelected,
    required this.onTap,
    required this.iconWidget,
    required this.iconContainerColor,
    required this.title,
    required this.description,
    required this.features,
    required this.featureIcons,
    super.key,
  });

  @override
  Widget build(BuildContext context) => GestureDetector(
    onTap: onTap,
    behavior: HitTestBehavior.opaque,
    child: AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: context.colors.onPrimary,
        borderRadius: BorderRadius.circular(AppCircular.r12),
        border: Border.all(
          color: isSelected ? context.colors.primary : context.colors.outline,
          width: isSelected ? 2 : 1,
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: context.colors.secondaryContainer,
              borderRadius: BorderRadius.circular(AppCircular.r8),
            ),
            child: Center(child: iconWidget),
          ),
          12.szW,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        title,
                        style: context.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
                      ),
                    ),
                    Container(
                      width: 20,
                      height: 20,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: isSelected
                              ? context.colors.primary
                              : AppColors.lightGrey,
                          width: isSelected ? 5.5 : 1.5,
                        ),
                      ),
                    ),
                  ],
                ),
                4.szH,
                Text(
                  description,
                  style: context.textTheme.labelLarge?.copyWith(color: context.colors.onSurfaceVariant, fontWeight: FontWeight.w400, 
                    height: 1.45,
                  ),
                ),
                if (features.isNotEmpty) ...[
                  8.szH,
                  Text(
                    features.join(' · '),
                    style: context.textTheme.bodySmall?.copyWith(
                      height: 1.4,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    ),
  );
}
