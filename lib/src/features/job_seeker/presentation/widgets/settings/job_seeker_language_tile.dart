import 'package:m_kemet/generated/l10n.dart';
import 'package:m_kemet/src/config/res/color_manager.dart';
import 'package:m_kemet/src/config/res/font_manager.dart';
import 'package:m_kemet/src/config/res/text_style_extensions.dart';
import 'package:m_kemet/src/core/extensions/sized_box_helper.dart';
import 'package:m_kemet/src/core/widgets/buttons/language_switcher_button.dart';
import 'package:material_ui/material_ui.dart';

class JobSeekerLanguageTile extends StatelessWidget {
  const JobSeekerLanguageTile({super.key});

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: AppColors.whiteColor,
      borderRadius: BorderRadius.circular(12),
      border: Border.all(color: AppColors.borderGrey),
    ),
    child: Row(
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: AppColors.chipBg,
            borderRadius: BorderRadius.circular(8),
          ),
          child: const Icon(
            Icons.language_rounded,
            color: AppColors.darkNavy,
            size: 22,
          ),
        ),
        12.szW,
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                S.of(context).appLanguageTitle,
                style: getTextStyle().darkNavy.w600.s16,
              ),
              4.szH,
              Text(
                S.of(context).appLanguageSub,
                style: getTextStyle().greyColor.w400.s13,
              ),
            ],
          ),
        ),
        const LanguageSwitcherButton(),
      ],
    ),
  );
}
