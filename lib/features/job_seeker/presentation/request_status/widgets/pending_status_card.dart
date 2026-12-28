import 'package:m_kemet/core/extensions/context_extension.dart';
import 'package:m_kemet/core/extensions/sized_box_helper.dart';
import 'package:m_kemet/core/widgets/display/status_badge.dart';
import 'package:m_kemet/features/job_seeker/presentation/request_status/widgets/application_timeline_step.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:material_ui/material_ui.dart';

class PendingStatusCard extends StatelessWidget {
  final int? requestId;

  const PendingStatusCard({super.key, this.requestId});

  @override
  Widget build(BuildContext context) => Container(
    width: double.infinity,
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: context.colors.onPrimary,
      borderRadius: BorderRadius.circular(12),
      border: Border.all(color: context.colors.outline),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          spacing: 12,
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: context.statusColors.warningContainer,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(
                Icons.hourglass_top_rounded,
                color: context.statusColors.warning,
                size: 22,
              ),
            ),
            Expanded(
              child: Align(
                alignment: AlignmentDirectional.centerEnd,
                child: StatusBadge(
                  label: S.of(context).statusPending,
                  color: context.statusColors.warning,
                  bgColor: context.statusColors.warningContainer,
                ),
              ),
            ),
          ],
        ),
        16.szH,
        Text(
          S.of(context).pendingHeaderTitle,
          style: context.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
        8.szH,
        Text(
          S.of(context).pendingHeaderDesc,
          style: context.textTheme.bodyMedium?.copyWith(color: context.colors.onSurfaceVariant, height: 1.5),
        ),
        20.szH,
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: context.colors.surface,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: context.colors.outline),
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
            color: context.colors.secondaryContainer,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            children: [
              if (requestId != null) ...[
                _PendingInfoRow(
                  icon: Icons.tag_rounded,
                  label: S.of(context).requestIdLabel,
                  value: '#$requestId',
                ),
                const Divider(height: 16),
              ],
              _PendingInfoRow(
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
}

class _PendingInfoRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _PendingInfoRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) => Row(
    spacing: 8,
    children: [
      Icon(icon, size: 16, color: context.colors.primary),
      Expanded(
        child: Text(
          label,
          style: context.textTheme.labelLarge?.copyWith(
            color: context.colors.onSurfaceVariant,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
      Flexible(
        child: Text(
          value,
          textAlign: TextAlign.end,
          style: context.textTheme.labelLarge?.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    ],
  );
}
