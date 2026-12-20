import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:m_kemet/src/core/di/service_locator.dart';
import 'package:m_kemet/src/core/extensions/context_extension.dart';
import 'package:m_kemet/src/core/extensions/sized_box_helper.dart';
import 'package:m_kemet/src/core/navigation/named_routes.dart';
import 'package:m_kemet/src/core/navigation/navigator.dart';
import 'package:m_kemet/src/core/theme/app_sizes.dart';
import 'package:m_kemet/src/core/theme/color_manager.dart';
import 'package:m_kemet/src/core/widgets/display/setting_action_tile.dart';
import 'package:m_kemet/src/core/widgets/feedback/custom_snack_bar.dart';
import 'package:m_kemet/src/core/widgets/sheets/confirm_action_bottom_sheet.dart';
import 'package:m_kemet/src/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:m_kemet/src/features/job_seeker/presentation/bloc/job_seeker_profile_bloc.dart';
import 'package:m_kemet/src/features/job_seeker/presentation/widgets/settings/job_seeker_language_tile.dart';
import 'package:m_kemet/src/features/job_seeker/presentation/widgets/settings/job_seeker_notification_toggle_tile.dart';
import 'package:m_kemet/src/features/job_seeker/presentation/widgets/settings/job_seeker_request_status_tile.dart';
import 'package:m_kemet/src/features/notifications/presentation/bloc/notifications_bloc.dart';
import 'package:m_kemet/src/features/notifications/presentation/bloc/notifications_state.dart';
import 'package:material_ui/material_ui.dart';

class JobSeekerSettingsTab extends StatelessWidget {
  const JobSeekerSettingsTab({super.key});

  void _showLogoutWarningSheet(BuildContext context) {
    showConfirmActionBottomSheet(
      context,
      icon: Icons.logout_rounded,
      iconBgColor: context.colors.secondaryContainer,
      iconColor: context.colors.primary,
      title: S.of(context).logoutConfirmTitle,
      message: S.of(context).jobSeekerLogoutConfirmMsg,
      cancelLabel: S.of(context).cancel,
      confirmLabel: S.of(context).logout,
      confirmColor: context.colors.primary,
      onConfirm: () async {
        showDialog<void>(
          context: context,
          barrierDismissible: false,
          builder: (_) => const Center(
            child: CircularProgressIndicator(color: AppColors.darkNavy),
          ),
        );

        await context.read<AuthBloc>().logout();

        if (context.mounted) {
          CustomSnackBar.showSuccess(
            context,
            message: S.of(context).logoutSuccess,
          );
          Navigator.of(context, rootNavigator: true).pop();
        }
        await Go.offAllNamed(NamedRoutes.userTypeSelection);
      },
    );
  }

  void _showDeleteAccountWarningSheet(BuildContext context) {
    showConfirmActionBottomSheet(
      context,
      icon: Icons.warning_amber_rounded,
      iconBgColor: context.colors.errorContainer,
      iconColor: context.colors.error,
      title: S.of(context).jobSeekerDeleteAccountConfirmTitle,
      message: S.of(context).jobSeekerDeleteAccountConfirmMsg,
      cancelLabel: S.of(context).cancel,
      confirmLabel: S.of(context).confirmDeleteAction,
      confirmColor: context.colors.error,
      onConfirm: () async {
        showDialog<void>(
          context: context,
          barrierDismissible: false,
          builder: (_) => const Center(
            child: CircularProgressIndicator(color: AppColors.errorRed),
          ),
        );

        final success = await context.read<AuthBloc>().deleteAccount();

        if (context.mounted) {
          Navigator.of(context, rootNavigator: true).pop();
        }

        if (success) {
          if (context.mounted) {
            CustomSnackBar.showSuccess(
              context,
              message: S.of(context).deleteAccountSuccess,
            );
          }
          await Go.offAllNamed(NamedRoutes.userTypeSelection);
        } else {
          if (context.mounted) {
            final error =
                context.read<AuthBloc>().state.errorMessage ??
                S.of(context).deleteAccountFailure;
            CustomSnackBar.showError(context, message: error);
          }
        }
      },
    );
  }

  @override
  Widget build(BuildContext context) => RefreshIndicator(
    onRefresh: () async {
      await context.read<JobSeekerProfileBloc>().refreshProfile();
    },
    color: context.colors.primary,
    backgroundColor: context.colors.onPrimary,
    child: SingleChildScrollView(
      physics: const AlwaysScrollableScrollPhysics(
        parent: BouncingScrollPhysics(),
      ),
      padding: const EdgeInsets.symmetric(vertical: AppPadding.pH12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            S.of(context).navSettings,
            style: context.textTheme.titleLarge,
          ),

          20.szH,

          // 1. Application Request Status Highlight Tile
          const JobSeekerRequestStatusTile(),

          14.szH,

          // 2. Notifications Toggle
          BlocProvider.value(
            value: sl<NotificationsBloc>()..loadNotificationStatus(),
            child: BlocSelector<NotificationsBloc, NotificationsState, bool>(
              selector: (state) => state.notificationsEnabled,
              builder: (context, enabled) => JobSeekerNotificationToggleTile(
                value: enabled,
                onChanged: (val) {
                  context.read<NotificationsBloc>().toggleNotificationStatus(
                    val,
                  );
                  CustomSnackBar.showSuccess(
                    context,
                    message: val
                        ? S.of(context).notificationsEnabledMsg
                        : S.of(context).notificationsDisabledMsg,
                  );
                },
              ),
            ),
          ),

          14.szH,

          // 3. Language Switcher
          const JobSeekerLanguageTile(),

          14.szH,

          // 6. Logout
          SettingActionTile(
            icon: Icons.logout_rounded,
            iconBgColor: context.colors.secondaryContainer,
            iconColor: context.colors.primary,
            title: S.of(context).logout,
            subtitle: S.of(context).logoutSub,
            onTap: () => _showLogoutWarningSheet(context),
          ),

          14.szH,

          // 7. Delete Account
          SettingActionTile(
            icon: Icons.delete_outline_rounded,
            iconBgColor: context.colors.errorContainer,
            iconColor: context.colors.error,
            title: S.of(context).deleteAccount,
            subtitle: S.of(context).jobSeekerDeleteAccountSub,
            onTap: () => _showDeleteAccountWarningSheet(context),
          ),

          100.szH,
        ],
      ),
    ),
  );
}
