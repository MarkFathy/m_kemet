import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:m_kemet/core/extensions/context_extension.dart';
import 'package:m_kemet/core/widgets/sheets/confirm_action_bottom_sheet.dart';
import 'package:m_kemet/features/job_seeker/presentation/company_detail/bloc/company_detail_bloc.dart';
import 'package:m_kemet/features/job_seeker/presentation/company_detail/bloc/company_detail_state.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:material_ui/material_ui.dart';

/// Primary CTA / eligibility notice on the Company Detail screen.
class CompanyDetailActionBar extends StatelessWidget {
  const CompanyDetailActionBar({super.key});

  @override
  Widget build(BuildContext context) =>
      BlocBuilder<CompanyDetailBloc, CompanyDetailState>(
        buildWhen: (prev, curr) =>
            prev.canApply != curr.canApply ||
            prev.candidateApprovalStatus != curr.candidateApprovalStatus ||
            prev.candidateRejectionReason != curr.candidateRejectionReason ||
            prev.isApplying != curr.isApplying ||
            prev.company?.hasApplied != curr.company?.hasApplied,
        builder: (context, state) {
          if (!state.canApply) {
            return _NotEligibleNoticeCard(
              approvalStatus: state.candidateApprovalStatus,
              rejectionReason: state.candidateRejectionReason,
            );
          }

          final hasApplied = state.company?.hasApplied ?? false;
          final isApplying = state.isApplying;

          if (hasApplied) {
            return SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: null,
                style: ElevatedButton.styleFrom(
                  disabledBackgroundColor: context.statusColors.successContainer,
                  disabledForegroundColor: context.statusColors.success,
                  padding: const EdgeInsets.symmetric(
                    vertical: 14,
                    horizontal: 12,
                  ),
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                    side: BorderSide(
                      color: context.statusColors.success.withValues(alpha: 0.4),
                      width: 1.2,
                    ),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  mainAxisSize: MainAxisSize.min,
                  spacing: 8,
                  children: [
                    Icon(
                      Icons.check_circle_rounded,
                      size: 18,
                      color: context.statusColors.success,
                    ),
                    Flexible(
                      child: Text(
                        S.of(context).appliedToCompanyLabel,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: context.textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w700,
                          color: context.statusColors.success,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          }

          return SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: isApplying
                  ? null
                  : () => _showApplyBottomSheet(context),
              style: ElevatedButton.styleFrom(
                backgroundColor: context.colors.primary,
                foregroundColor: context.colors.onPrimary,
                disabledBackgroundColor: context.colors.secondaryContainer,
                disabledForegroundColor: context.colors.primary,
                padding: const EdgeInsets.symmetric(
                  vertical: 14,
                  horizontal: 12,
                ),
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: isApplying
                  ? Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      mainAxisSize: MainAxisSize.min,
                      spacing: 10,
                      children: [
                        SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(
                            strokeWidth: 2.2,
                            valueColor: AlwaysStoppedAnimation<Color>(
                              context.colors.primary,
                            ),
                            backgroundColor: context.colors.tertiary.withValues(
                              alpha: 0.35,
                            ),
                          ),
                        ),
                        Flexible(
                          child: Text(
                            S.of(context).applyingToCompany,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: context.textTheme.titleSmall?.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ],
                    )
                  : Text(
                      S.of(context).applyToCompanyAction,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: context.textTheme.titleSmall?.copyWith(color: context.colors.onPrimary, fontWeight: FontWeight.w700),
                    ),
            ),
          );
        },
      );

  void _showApplyBottomSheet(BuildContext context) {
    final bloc = context.read<CompanyDetailBloc>();
    final s = S.of(context);
    showConfirmActionBottomSheet(
      context,
      icon: Icons.assignment_turned_in_rounded,
      iconBgColor: context.colors.secondaryContainer,
      iconColor: context.colors.primary,
      title: s.confirmApplyTitle,
      message: s.confirmApplyMessage,
      cancelLabel: s.cancel,
      confirmLabel: s.confirmSendAction,
      confirmColor: context.colors.primary,
      onConfirm: bloc.applyToCompany,
    );
  }
}

class _NotEligibleNoticeCard extends StatelessWidget {
  final String? approvalStatus;
  final String? rejectionReason;

  const _NotEligibleNoticeCard({
    this.approvalStatus,
    this.rejectionReason,
  });

  @override
  Widget build(BuildContext context) {
    final normalizedStatus = approvalStatus?.toLowerCase().trim();
    final isRejected = normalizedStatus == 'rejected';
    final isFormApproved = normalizedStatus == 'approved';
    final bgColor = isRejected
        ? context.colors.errorContainer
        : context.statusColors.warningContainer;
    final accentColor = isRejected
        ? context.colors.error
        : context.statusColors.warning;
    final icon = isRejected
        ? Icons.cancel_outlined
        : Icons.hourglass_top_rounded;
    final s = S.of(context);

    final subtitle = isRejected
        ? (rejectionReason != null && rejectionReason!.isNotEmpty
              ? '${s.cannotApplyRejectedSub}\n${s.rejectionReasonLabel}: $rejectionReason'
              : s.cannotApplyRejectedSub)
        : (isFormApproved
              ? s.cannotApplyDocsOrVideoPendingSub
              : s.cannotApplyPendingSub);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: accentColor.withValues(alpha: 0.35)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 12,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: context.colors.onPrimary.withValues(alpha: 0.7),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: accentColor, size: 20),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 4,
              children: [
                Text(
                  s.cannotApplyTitle,
                  style: context.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: accentColor,
                  ),
                ),
                Text(
                  subtitle,
                  style: context.textTheme.labelLarge?.copyWith(
                    fontWeight: FontWeight.w500,
                    height: 1.45,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
