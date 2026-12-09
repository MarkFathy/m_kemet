import 'package:m_kemet/generated/l10n.dart';
import 'package:m_kemet/src/config/res/color_manager.dart';
import 'package:m_kemet/src/config/res/font_manager.dart';
import 'package:m_kemet/src/config/res/text_style_extensions.dart';
import 'package:m_kemet/src/core/extensions/sized_box_helper.dart';
import 'package:material_ui/material_ui.dart';

class ImportantInfoNoticeCard extends StatelessWidget {
  const ImportantInfoNoticeCard({super.key});

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
    decoration: BoxDecoration(
      color: AppColors.softBlueBg,
      borderRadius: BorderRadius.circular(12),
      border: Border.all(color: AppColors.borderGrey),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Icon(
              Icons.info_outline_rounded,
              color: AppColors.darkNavy,
              size: 20,
            ),
            8.szW,
            Expanded(
              child: Text(
                S.of(context).importantInfoTitle,
                style: getTextStyle().darkNavy.w600.s16,
              ),
            ),
          ],
        ),
        8.szH,
        Text(
          S.of(context).importantInfoDesc,
          style: getTextStyle().darkNavy.w400.s13.copyWith(height: 1.5),
        ),
      ],
    ),
  );
}
