import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:m_kemet/core/extensions/context_extension.dart';
import 'package:m_kemet/core/extensions/sized_box_helper.dart';
import 'package:m_kemet/core/navigation/named_routes.dart';
import 'package:m_kemet/core/navigation/navigator.dart';
import 'package:m_kemet/core/theme/app_sizes.dart';
import 'package:m_kemet/core/widgets/display/setting_action_tile.dart';
import 'package:m_kemet/core/widgets/display/settings_language_tile.dart';
import 'package:m_kemet/core/widgets/display/settings_notification_toggle_tile.dart';
import 'package:m_kemet/core/widgets/feedback/custom_snack_bar.dart';
import 'package:m_kemet/features/auth/presentation/shared/account_action_sheets.dart';
import 'package:m_kemet/features/notifications/presentation/notifications/bloc/notifications_bloc.dart';
import 'package:m_kemet/features/notifications/presentation/notifications/bloc/notifications_state.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:material_ui/material_ui.dart';

class SettingsTab extends StatelessWidget {
  const SettingsTab({super.key});

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.symmetric(vertical: AppPadding.pH12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(s.navSettings, style: context.textTheme.titleLarge),
          20.szH,
          BlocSelector<NotificationsBloc, NotificationsState, bool>(
            selector: (state) => state.notificationsEnabled,
            builder: (context, enabled) => SettingsNotificationToggleTile(
              value: enabled,
              onChanged: (val) {
                context.read<NotificationsBloc>().toggleNotificationStatus(val);
                CustomSnackBar.showSuccess(
                  context,
                  message: val
                      ? s.notificationsEnabledMsg
                      : s.notificationsDisabledMsg,
                );
              },
            ),
          ),
          14.szH,
          SettingActionTile(
            icon: Icons.bookmark_border_rounded,
            iconBgColor: context.statusColors.warningContainer,
            iconColor: context.statusColors.warning,
            title: s.savedCandidatesTitle,
            subtitle: s.savedCandidatesSub,
            onTap: () => Go.toNamed(NamedRoutes.savedCandidates),
          ),
          14.szH,
          const SettingsLanguageTile(),
          14.szH,
          SettingActionTile(
            icon: Icons.logout_rounded,
            iconBgColor: context.colors.secondaryContainer,
            iconColor: context.colors.primary,
            title: s.logout,
            subtitle: s.logoutSub,
            onTap: () => showLogoutConfirmationSheet(
              context,
              message: s.logoutConfirmMsg,
            ),
          ),
          14.szH,
          SettingActionTile(
            icon: Icons.delete_outline_rounded,
            iconBgColor: context.colors.errorContainer,
            iconColor: context.colors.error,
            title: s.deleteAccount,
            subtitle: s.deleteAccountSub,
            onTap: () => showDeleteAccountConfirmationSheet(
              context,
              title: s.deleteAccountConfirmTitle,
              message: s.deleteAccountConfirmMsg,
            ),
          ),
          100.szH,
        ],
      ),
    );
  }
}
