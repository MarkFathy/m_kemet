import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:m_kemet/src/config/res/color_manager.dart';
import 'package:m_kemet/src/config/res/font_manager.dart';
import 'package:m_kemet/src/config/res/text_style_extensions.dart';
import 'package:m_kemet/src/core/extensions/sized_box_helper.dart';
import 'package:m_kemet/src/core/navigation/named_routes.dart';
import 'package:m_kemet/src/core/navigation/navigator.dart';
import 'package:m_kemet/src/core/services/notification_service.dart';
import 'package:m_kemet/src/features/job_seeker/presentation/bloc/job_seeker_profile_bloc.dart';
import 'package:m_kemet/src/features/job_seeker/presentation/bloc/job_seeker_profile_state.dart';
import 'package:m_kemet/src/features/job_seeker/presentation/view/request_status_screen.dart';
import 'package:material_ui/material_ui.dart';

class JobSeekerRequestStatusTile extends StatefulWidget {
  const JobSeekerRequestStatusTile({super.key});

  @override
  State<JobSeekerRequestStatusTile> createState() =>
      _JobSeekerRequestStatusTileState();
}

class _JobSeekerRequestStatusTileState
    extends State<JobSeekerRequestStatusTile> {
  @override
  void initState() {
    super.initState();
    // Instant update when any push notification arrives. Status is also
    // refreshed on mount, app resume, tab switch, pull-to-refresh and when
    // returning from the status screen, so no polling is needed.
    NotificationService.notificationTriggerNotifier.addListener(
      _onNotificationReceived,
    );
  }

  void _onNotificationReceived() {
    if (mounted) {
      unawaited(context.read<JobSeekerProfileBloc>().refreshProfile());
    }
  }

  @override
  void dispose() {
    NotificationService.notificationTriggerNotifier.removeListener(
      _onNotificationReceived,
    );
    super.dispose();
  }

  @override
  Widget build(BuildContext context) =>
      BlocBuilder<JobSeekerProfileBloc, JobSeekerProfileState>(
        buildWhen: (previous, current) =>
            previous.profileDetail != current.profileDetail,
        builder: (context, state) {
          final statusStr = state.profileDetail?.status?.toLowerCase().trim();
          final Color statusColor;
          final Color statusBgColor;
          final IconData statusIcon;
          final String statusLabel;
          final RequestApprovalStatus initialStatusEnum;

          if (statusStr == 'approved') {
            statusColor = AppColors.successGreen;
            statusBgColor = AppColors.successBg;
            statusIcon = Icons.check_circle_rounded;
            statusLabel = S.of(context).statusApproved;
            initialStatusEnum = RequestApprovalStatus.approved;
          } else if (statusStr == 'rejected') {
            statusColor = AppColors.errorRed;
            statusBgColor = AppColors.errorBg;
            statusIcon = Icons.cancel_rounded;
            statusLabel = S.of(context).statusRejected;
            initialStatusEnum = RequestApprovalStatus.rejected;
          } else {
            statusColor = AppColors.warningAmber;
            statusBgColor = AppColors.warningBg;
            statusIcon = Icons.hourglass_top_rounded;
            statusLabel = S.of(context).statusPending;
            initialStatusEnum = RequestApprovalStatus.pending;
          }

          return InkWell(
            onTap: () async {
              await Go.toNamed(
                NamedRoutes.requestStatus,
                arguments: initialStatusEnum,
              );
              // Reload profile from backend so the status badge is always up-to-date
              if (context.mounted) {
                await context.read<JobSeekerProfileBloc>().refreshProfile();
              }
            },
            borderRadius: BorderRadius.circular(12),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.whiteColor,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppColors.borderGrey),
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
                      children: [
                        Row(
                          children: [
                            Flexible(
                              child: Text(
                                S.of(context).requestStatusScreenTitle,
                                style: getTextStyle().darkNavy.w600.s16,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            8.szW,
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
                                style: getTextStyle().w600.s12.copyWith(
                                  color: statusColor,
                                ),
                              ),
                            ),
                          ],
                        ),
                        4.szH,
                        Text(
                          S.of(context).requestStatusTileSubtitle,
                          style: getTextStyle().greyColor.w400.s13,
                        ),
                      ],
                    ),
                  ),
                  Transform.flip(
                    flipX: Directionality.of(context) == TextDirection.rtl,
                    child: const Icon(
                      Icons.arrow_forward_ios_rounded,
                      size: 16,
                      color: AppColors.greyColor,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      );
}
