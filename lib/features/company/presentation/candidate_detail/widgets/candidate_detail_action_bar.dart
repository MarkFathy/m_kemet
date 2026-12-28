import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:m_kemet/core/extensions/context_extension.dart';
import 'package:m_kemet/core/widgets/sheets/confirm_action_bottom_sheet.dart';
import 'package:m_kemet/features/company/presentation/candidate_detail/bloc/candidate_detail_bloc.dart';
import 'package:m_kemet/features/company/presentation/candidate_detail/bloc/candidate_detail_event.dart';
import 'package:m_kemet/features/company/presentation/candidate_detail/bloc/candidate_detail_state.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:material_ui/material_ui.dart';

class CandidateDetailActionBar extends StatelessWidget {
  const CandidateDetailActionBar({super.key});

  void _showConfirmContactRequestSheet(BuildContext context) {
    showConfirmActionBottomSheet(
      context,
      icon: Icons.person_add_alt_1_rounded,
      iconBgColor: context.colors.secondaryContainer,
      iconColor: context.colors.primary,
      title: S.of(context).confirmContactRequestTitle,
      message: S.of(context).confirmContactRequestMsg,
      cancelLabel: S.of(context).cancel,
      confirmLabel: S.of(context).confirmSendAction,
      confirmColor: context.colors.primary,
      onConfirm: () {
        context.read<CandidateDetailBloc>().add(
          const CandidateDetailEvent.contactRequestSent(),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) =>
      BlocSelector<
        CandidateDetailBloc,
        CandidateDetailState,
        (bool, bool, String?)
      >(
        selector: (state) => (
          state.isContactRequestSent,
          state.isSendingContactRequest,
          state.contactRequestStatusLabel,
        ),
        builder: (context, selected) {
          final (isSent, isSending, statusLabel) = selected;
          final isApproved =
              (statusLabel?.contains('مقبول') ?? false) ||
              (statusLabel?.toLowerCase().contains('approved') ?? false);

          return SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: (isSent || isSending)
                  ? null
                  : () => _showConfirmContactRequestSheet(context),
              style: ElevatedButton.styleFrom(
                backgroundColor: context.colors.primary,
                foregroundColor: context.colors.onPrimary,
                disabledBackgroundColor: isSending
                    ? context.colors.secondaryContainer
                    : context.colors.outline,
                disabledForegroundColor: context.colors.primary,
                padding: const EdgeInsets.symmetric(
                  vertical: 14,
                  horizontal: 12,
                ),
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                  side: isSending
                      ? BorderSide(
                          color: context.colors.primary.withValues(alpha: 0.2),
                          width: 1.2,
                        )
                      : (isSent
                            ? BorderSide(
                                color: context.statusColors.warning.withValues(
                                  alpha: 0.5,
                                ),
                                width: 1.2,
                              )
                            : BorderSide.none),
                ),
              ),
              child: isSending
                  ? Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      mainAxisSize: MainAxisSize.min,
                      spacing: 10,
                      children: [
                        SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2.4,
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
                            S.of(context).sendingContactRequest,
                            overflow: TextOverflow.ellipsis,
                            style: context.textTheme.titleSmall?.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ],
                    )
                  : (isSent
                        ? Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            mainAxisSize: MainAxisSize.min,
                            spacing: 8,
                            children: [
                              Icon(
                                isApproved
                                    ? Icons.check_circle_rounded
                                    : Icons.hourglass_top_rounded,
                                size: 18,
                                color: isApproved
                                    ? context.statusColors.success
                                    : context.statusColors.warning,
                              ),
                              Flexible(
                                child: Text(
                                  statusLabel ??
                                      S.of(context).contactRequestPending,
                                  style: context.textTheme.titleSmall,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          )
                        : Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            mainAxisSize: MainAxisSize.min,
                            spacing: 8,
                            children: [
                              Icon(
                                Icons.person_add_alt_1_rounded,
                                size: 18,
                                color: context.colors.onPrimary,
                              ),
                              Flexible(
                                child: Text(
                                  S.of(context).requestContact,
                                  overflow: TextOverflow.ellipsis,
                                  style: context.textTheme.titleSmall?.copyWith(
                                    color: context.colors.onPrimary,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                            ],
                          )),
            ),
          );
        },
      );
}
