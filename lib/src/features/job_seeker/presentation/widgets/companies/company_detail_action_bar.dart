import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:m_kemet/src/config/res/color_manager.dart';
import 'package:m_kemet/src/config/res/font_manager.dart';
import 'package:m_kemet/src/config/res/text_style_extensions.dart';
import 'package:m_kemet/src/core/extensions/sized_box_helper.dart';
import 'package:m_kemet/src/core/widgets/confirm_action_bottom_sheet.dart';
import 'package:m_kemet/src/features/job_seeker/presentation/bloc/company_detail_bloc.dart';
import 'package:m_kemet/src/features/job_seeker/presentation/bloc/company_detail_state.dart';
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
            return _buildNotEligibleNotice(
              context,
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
                  disabledBackgroundColor: AppColors.successBg,
                  disabledForegroundColor: AppColors.successGreen,
                  padding: const EdgeInsets.symmetric(
                    vertical: 14,
                    horizontal: 12,
                  ),
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                    side: BorderSide(
                      color: AppColors.successGreen.withValues(alpha: 0.4),
                      width: 1.2,
                    ),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.check_circle_rounded,
                      size: 18,
                      color: AppColors.successGreen,
                    ),
                    8.szW,
                    Flexible(
                      child: Text(
                        S.of(context).appliedToCompanyLabel,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: getTextStyle().w700.s14.copyWith(
                          color: AppColors.successGreen,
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
                backgroundColor: AppColors.darkNavy,
                foregroundColor: AppColors.whiteColor,
                disabledBackgroundColor: AppColors.softBlueBg,
                disabledForegroundColor: AppColors.darkNavy,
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
                      children: [
                        SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(
                            strokeWidth: 2.2,
                            valueColor: const AlwaysStoppedAnimation<Color>(
                              AppColors.darkNavy,
                            ),
                            backgroundColor: AppColors.skyBlue.withValues(
                              alpha: 0.35,
                            ),
                          ),
                        ),
                        10.szW,
                        Flexible(
                          child: Text(
                            S.of(context).applyingToCompany,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: getTextStyle().darkNavy.w700.s14,
                          ),
                        ),
                      ],
                    )
                  : Text(
                      S.of(context).applyToCompanyAction,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: getTextStyle().whiteColor.w700.s14,
                    ),
            ),
          );
        },
      );

  Widget _buildNotEligibleNotice(
    BuildContext context, {
    String? approvalStatus,
    String? rejectionReason,
  }) {
    final normalizedStatus = approvalStatus?.toLowerCase().trim();
    final isRejected = normalizedStatus == 'rejected';
    final isFormApproved = normalizedStatus == 'approved';
    final bgColor = isRejected ? AppColors.errorBg : AppColors.warningBg;
    final accentColor = isRejected
        ? AppColors.errorRed
        : AppColors.warningAmber;
    final icon = isRejected
        ? Icons.cancel_outlined
        : Icons.hourglass_top_rounded;
    final s = S.of(context);

    final subtitle = isRejected
        ? (rejectionReason != null && rejectionReason.isNotEmpty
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
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: AppColors.whiteColor.withValues(alpha: 0.7),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: accentColor, size: 20),
          ),
          12.szW,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  s.cannotApplyTitle,
                  style: getTextStyle().w700.s14.copyWith(color: accentColor),
                ),
                4.szH,
                Text(
                  subtitle,
                  style: getTextStyle().darkNavy.w500.s13.copyWith(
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

  void _showApplyBottomSheet(BuildContext context) {
    final bloc = context.read<CompanyDetailBloc>();
    final s = S.of(context);
    showConfirmActionBottomSheet(
      context,
      icon: Icons.assignment_turned_in_rounded,
      iconBgColor: AppColors.softBlueBg,
      iconColor: AppColors.darkNavy,
      title: s.confirmApplyTitle,
      message: s.confirmApplyMessage,
      cancelLabel: s.cancel,
      confirmLabel: s.confirmSendAction,
      confirmColor: AppColors.darkNavy,
      onConfirm: bloc.applyToCompany,
    );
  }
}
