import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:m_kemet/core/extensions/context_extension.dart';
import 'package:m_kemet/core/extensions/sized_box_helper.dart';
import 'package:m_kemet/core/navigation/named_routes.dart';
import 'package:m_kemet/core/navigation/navigator.dart';
import 'package:m_kemet/features/job_seeker/domain/entities/contact_requests/request_approval_status.dart';
import 'package:m_kemet/features/job_seeker/presentation/profile/bloc/job_seeker_profile_bloc.dart';
import 'package:m_kemet/features/job_seeker/presentation/profile/bloc/job_seeker_profile_event.dart';
import 'package:m_kemet/features/job_seeker/presentation/profile/bloc/job_seeker_profile_state.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:material_ui/material_ui.dart';

/// Pure presentation tile showing candidate approval status.
///
/// Push-notification refreshes are owned centrally by [JobSeekerProfileBloc].
class JobSeekerRequestStatusTile extends StatelessWidget {
  const JobSeekerRequestStatusTile({super.key});

  @override
  Widget build(BuildContext context) =>
      BlocSelector<JobSeekerProfileBloc, JobSeekerProfileState, String?>(
        selector: (state) => state.profileDetail?.status,
        builder: (context, rawStatus) {
          final s = S.of(context);
          final statusStr = rawStatus?.toLowerCase().trim();
          final (
            statusColor,
            statusBgColor,
            statusIcon,
            statusLabel,
            initialStatusEnum,
          ) = switch (statusStr) {
            'approved' => (
              context.statusColors.success,
              context.statusColors.successContainer,
              Icons.check_circle_rounded,
              s.statusApproved,
              RequestApprovalStatus.approved,
            ),
            'rejected' => (
              context.colors.error,
              context.colors.errorContainer,
              Icons.cancel_rounded,
              s.statusRejected,
              RequestApprovalStatus.rejected,
            ),
            _ => (
              context.statusColors.warning,
              context.statusColors.warningContainer,
              Icons.hourglass_top_rounded,
              s.statusPending,
              RequestApprovalStatus.pending,
            ),
          };

          return InkWell(
            onTap: () async {
              await Go.toNamed(
                NamedRoutes.requestStatus,
                arguments: initialStatusEnum,
              );
              if (context.mounted) {
                context.read<JobSeekerProfileBloc>().add(
                  const JobSeekerProfileEvent.refreshRequested(),
                );
              }
            },
            borderRadius: BorderRadius.circular(12),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: context.colors.onPrimary,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: context.colors.outline),
              ),
              child: Row(
                children: [
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: statusBgColor,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Icon(statusIcon, color: statusColor, size: 22),
                  ),
                  14.szW,
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      spacing: 4,
                      children: [
                        Row(
                          spacing: 8,
                          children: [
                            Flexible(
                              child: Text(
                                s.requestStatusScreenTitle,
                                style: context.textTheme.titleMedium,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            AnimatedContainer(
                              duration: const Duration(milliseconds: 300),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 2,
                              ),
                              decoration: BoxDecoration(
                                color: statusBgColor,
                                borderRadius: BorderRadius.circular(999),
                              ),
                              child: Text(
                                statusLabel,
                                style: context.textTheme.labelMedium?.copyWith(
                                  color: statusColor,
                                ),
                              ),
                            ),
                          ],
                        ),
                        4.szH,
                        Text(
                          s.requestStatusTileSubtitle,
                          style: context.textTheme.labelLarge?.copyWith(
                            color: context.colors.onSurfaceVariant,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Icon(
                    Icons.arrow_forward_ios_rounded,
                    size: 16,
                    color: context.colors.onSurfaceVariant,
                  ),
                ],
              ),
            ),
          );
        },
      );
}
