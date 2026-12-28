import 'package:m_kemet/core/extensions/context_extension.dart';
import 'package:m_kemet/core/extensions/sized_box_helper.dart';
import 'package:m_kemet/core/widgets/display/status_badge.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:material_ui/material_ui.dart';

class ApprovedStatusCard extends StatelessWidget {
  const ApprovedStatusCard({super.key});

  @override
  Widget build(BuildContext context) => Container(
    width: double.infinity,
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: context.colors.onPrimary,
      borderRadius: BorderRadius.circular(12),
      border: Border.all(color: context.statusColors.success.withValues(alpha: 0.35)),
    ),
    child: Column(
      children: [
        Container(
          width: 56,
          height: 56,
          decoration: BoxDecoration(
            color: context.statusColors.successContainer,
            shape: BoxShape.circle,
          ),
          child: Icon(
            Icons.check_circle_rounded,
            color: context.statusColors.success,
            size: 32,
          ),
        ),
        14.szH,
        StatusBadge(
          label: S.of(context).statusApproved,
          color: context.statusColors.success,
          bgColor: context.statusColors.successContainer,
        ),
        14.szH,
        Text(
          S.of(context).approvedHeaderTitle,
          textAlign: TextAlign.center,
          style: context.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
        6.szH,
        Text(
          S.of(context).approvedHeaderDesc,
          textAlign: TextAlign.center,
          style: context.textTheme.labelLarge?.copyWith(color: context.colors.onSurfaceVariant, fontWeight: FontWeight.w400, height: 1.5),
        ),
        20.szH,
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: context.statusColors.successContainer,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: context.statusColors.success.withValues(alpha: 0.3),
            ),
          ),
          child: Column(
            spacing: 10,
            children: [
              _FeatureCheckRow(text: S.of(context).approvedFeature1),
              _FeatureCheckRow(text: S.of(context).approvedFeature2),
              _FeatureCheckRow(text: S.of(context).approvedFeature3),
            ],
          ),
        ),
      ],
    ),
  );
}

class _FeatureCheckRow extends StatelessWidget {
  final String text;

  const _FeatureCheckRow({required this.text});

  @override
  Widget build(BuildContext context) => Row(
    spacing: 10,
    children: [
      Icon(
        Icons.check_circle_outline_rounded,
        color: context.statusColors.success,
        size: 18,
      ),
      Expanded(
        child: Text(
          text,
          style: context.textTheme.labelLarge?.copyWith(height: 1.4),
        ),
      ),
    ],
  );
}
