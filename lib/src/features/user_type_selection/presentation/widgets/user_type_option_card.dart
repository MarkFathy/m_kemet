import 'package:m_kemet/src/config/res/app_sizes.dart';
import 'package:m_kemet/src/config/res/color_manager.dart';
import 'package:m_kemet/src/config/res/font_manager.dart';
import 'package:m_kemet/src/config/res/text_style_extensions.dart';
import 'package:m_kemet/src/core/extensions/sized_box_helper.dart';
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
        color: AppColors.whiteColor,
        borderRadius: BorderRadius.circular(AppCircular.r12),
        border: Border.all(
          color: isSelected ? AppColors.darkNavy : AppColors.borderGrey,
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
              color: AppColors.softBlueBg,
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
                        style: getTextStyle().darkNavy.w700.s16,
                      ),
                    ),
                    Container(
                      width: 20,
                      height: 20,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: isSelected
                              ? AppColors.darkNavy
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
                  style: getTextStyle().greyColor.w400.s13.copyWith(
                    height: 1.45,
                  ),
                ),
                if (features.isNotEmpty) ...[
                  8.szH,
                  Text(
                    features.join(' · '),
                    style: getTextStyle().greyColor.w400.s12.copyWith(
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
