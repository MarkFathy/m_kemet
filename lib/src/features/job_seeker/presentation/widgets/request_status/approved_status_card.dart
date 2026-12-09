import 'package:m_kemet/generated/l10n.dart';
import 'package:m_kemet/src/config/res/color_manager.dart';
import 'package:m_kemet/src/config/res/font_manager.dart';
import 'package:m_kemet/src/config/res/text_style_extensions.dart';
import 'package:m_kemet/src/core/extensions/sized_box_helper.dart';
import 'package:m_kemet/src/core/widgets/status_badge.dart';
import 'package:material_ui/material_ui.dart';

class ApprovedStatusCard extends StatelessWidget {
  const ApprovedStatusCard({super.key});

  @override
  Widget build(BuildContext context) => Container(
    width: double.infinity,
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: AppColors.whiteColor,
      borderRadius: BorderRadius.circular(12),
      border: Border.all(color: AppColors.successGreen.withValues(alpha: 0.35)),
    ),
    child: Column(
      children: [
        Container(
          width: 56,
          height: 56,
          decoration: const BoxDecoration(
            color: AppColors.successBg,
            shape: BoxShape.circle,
          ),
          child: const Icon(
            Icons.check_circle_rounded,
            color: AppColors.successGreen,
            size: 32,
          ),
        ),
        14.szH,
        StatusBadge(
          label: S.of(context).statusApproved,
          color: AppColors.successGreen,
          bgColor: AppColors.successBg,
        ),
        14.szH,
        Text(
          S.of(context).approvedHeaderTitle,
          textAlign: TextAlign.center,
          style: getTextStyle().darkNavy.w700.s18,
        ),
        6.szH,
        Text(
          S.of(context).approvedHeaderDesc,
          textAlign: TextAlign.center,
          style: getTextStyle().greyColor.w400.s13.copyWith(height: 1.5),
        ),
        20.szH,
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: AppColors.successBg,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: AppColors.successGreen.withValues(alpha: 0.3),
            ),
          ),
          child: Column(
            children: [
              _buildFeatureCheckRow(S.of(context).approvedFeature1),
              10.szH,
              _buildFeatureCheckRow(S.of(context).approvedFeature2),
              10.szH,
              _buildFeatureCheckRow(S.of(context).approvedFeature3),
            ],
          ),
        ),
      ],
    ),
  );

  Widget _buildFeatureCheckRow(String text) => Row(
    children: [
      const Icon(
        Icons.check_circle_outline_rounded,
        color: AppColors.successGreen,
        size: 18,
      ),
      10.szW,
      Expanded(
        child: Text(
          text,
          style: getTextStyle().darkNavy.w600.s13.copyWith(height: 1.4),
        ),
      ),
    ],
  );
}
