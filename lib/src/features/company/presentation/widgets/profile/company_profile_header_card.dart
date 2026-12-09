import 'package:m_kemet/generated/l10n.dart';
import 'package:m_kemet/src/config/res/color_manager.dart';
import 'package:m_kemet/src/config/res/font_manager.dart';
import 'package:m_kemet/src/config/res/text_style_extensions.dart';
import 'package:m_kemet/src/core/extensions/sized_box_helper.dart';
import 'package:material_ui/material_ui.dart';

class CompanyProfileHeaderCard extends StatelessWidget {
  final String companyName;
  final bool isVerified;
  final String? status;

  const CompanyProfileHeaderCard({
    super.key,
    required this.companyName,
    this.isVerified = false,
    this.status,
  });

  @override
  Widget build(BuildContext context) {
    final subtitleText = status == 'active'
        ? S.of(context).corporateAccountActive
        : (isVerified
              ? S.of(context).corporateAccountVerified
              : S.of(context).corporateAccount);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      decoration: BoxDecoration(
        color: AppColors.whiteColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.borderGrey),
      ),
      child: Row(
        children: [
          const CircleAvatar(
            radius: 28,
            backgroundColor: AppColors.softBlueBg,
            child: Icon(
              Icons.business_rounded,
              color: AppColors.darkNavy,
              size: 26,
            ),
          ),
          14.szW,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Flexible(
                      child: Text(
                        companyName.isNotEmpty
                            ? companyName
                            : S.of(context).companyAccount,
                        style: getTextStyle().darkNavy.w600.s16,
                      ),
                    ),
                    if (isVerified || status == 'active') ...[
                      6.szW,
                      const Icon(
                        Icons.verified_rounded,
                        size: 16,
                        color: AppColors.successGreen,
                      ),
                    ],
                  ],
                ),
                4.szH,
                Text(subtitleText, style: getTextStyle().greyColor.w400.s13),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
