import 'package:m_kemet/generated/l10n.dart';
import 'package:m_kemet/src/config/res/color_manager.dart';
import 'package:m_kemet/src/config/res/font_manager.dart';
import 'package:m_kemet/src/config/res/text_style_extensions.dart';
import 'package:m_kemet/src/core/extensions/sized_box_helper.dart';
import 'package:m_kemet/src/core/widgets/status_badge.dart';
import 'package:m_kemet/src/features/job_seeker/presentation/widgets/request_status/application_timeline_step.dart';
import 'package:material_ui/material_ui.dart';

class PendingStatusCard extends StatelessWidget {
  final int? requestId;

  const PendingStatusCard({super.key, this.requestId});

  @override
  Widget build(BuildContext context) => Container(
    width: double.infinity,
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: AppColors.whiteColor,
      borderRadius: BorderRadius.circular(12),
      border: Border.all(color: AppColors.borderGrey),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: AppColors.warningBg,
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(
                Icons.hourglass_top_rounded,
                color: AppColors.warningAmber,
                size: 22,
              ),
            ),
            12.szW,
            Expanded(
              child: Align(
                alignment: AlignmentDirectional.centerEnd,
                child: StatusBadge(
                  label: S.of(context).statusPending,
                  color: AppColors.warningAmber,
                  bgColor: AppColors.warningBg,
                ),
              ),
            ),
          ],
        ),
        16.szH,
        Text(
          S.of(context).pendingHeaderTitle,
          style: getTextStyle().darkNavy.w700.s18,
        ),
        8.szH,
        Text(
          S.of(context).pendingHeaderDesc,
          style: getTextStyle().greyColor.w400.s14.copyWith(height: 1.5),
        ),
        20.szH,
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: AppColors.pageBg,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppColors.borderGrey),
          ),
          child: Column(
            children: [
              ApplicationTimelineStep(
                stepNum: '1',
                title: S.of(context).step1Title,
                subtitle: S.of(context).timelineStepCompletedSub,
                isCompleted: true,
                isActive: false,
              ),
              const ApplicationTimelineDivider(isCompleted: true),
              ApplicationTimelineStep(
                stepNum: '2',
                title: S.of(context).step2Title,
                subtitle: S.of(context).timelineStepUnderReviewSub,
                isCompleted: false,
                isActive: true,
              ),
              const ApplicationTimelineDivider(isCompleted: false),
              ApplicationTimelineStep(
                stepNum: '3',
                title: S.of(context).step3Title,
                subtitle: S.of(context).timelineStepPendingReviewSub,
                isCompleted: false,
                isActive: false,
              ),
            ],
          ),
        ),
        16.szH,
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: AppColors.softBlueBg,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            children: [
              if (requestId != null) ...[
                _buildInfoRow(
                  icon: Icons.tag_rounded,
                  label: S.of(context).requestIdLabel,
                  value: '#$requestId',
                ),
                const Divider(height: 16, color: AppColors.borderGrey),
              ],
              _buildInfoRow(
                icon: Icons.timer_outlined,
                label: S.of(context).estimatedTimeLabel,
                value: S.of(context).estimatedTimeValue,
              ),
            ],
          ),
        ),
      ],
    ),
  );

  Widget _buildInfoRow({
    required IconData icon,
    required String label,
    required String value,
  }) => Row(
    children: [
      Icon(icon, size: 16, color: AppColors.darkNavy),
      8.szW,
      Expanded(child: Text(label, style: getTextStyle().greyColor.w500.s13)),
      8.szW,
      Flexible(
        child: Text(
          value,
          textAlign: TextAlign.end,
          style: getTextStyle().darkNavy.w700.s13,
        ),
      ),
    ],
  );
}
