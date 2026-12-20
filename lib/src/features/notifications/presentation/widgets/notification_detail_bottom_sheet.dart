import 'dart:async';

import 'package:m_kemet/generated/l10n.dart';
import 'package:m_kemet/src/core/extensions/context_extension.dart';
import 'package:m_kemet/src/core/extensions/sized_box_helper.dart';
import 'package:m_kemet/src/core/navigation/named_routes.dart';
import 'package:m_kemet/src/core/navigation/navigator.dart';
import 'package:m_kemet/src/core/theme/app_sizes.dart';
import 'package:m_kemet/src/core/theme/color_manager.dart';
import 'package:m_kemet/src/core/widgets/buttons/custom_button.dart';
import 'package:m_kemet/src/features/notifications/domain/entities/notification_entity.dart';
import 'package:material_ui/material_ui.dart';

class NotificationDetailBottomSheet extends StatelessWidget {
  final NotificationEntity notification;

  const NotificationDetailBottomSheet({super.key, required this.notification});

  static Future<void> show(
    BuildContext context,
    NotificationEntity notification,
  ) => showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (_) => NotificationDetailBottomSheet(notification: notification),
  );

  IconData _getIcon() {
    switch (notification.type) {
      case 'request':
        return Icons.work_outline_rounded;
      case 'approval':
        return Icons.verified_rounded;
      case 'status':
        return Icons.swap_horiz_rounded;
      case 'security':
        return Icons.shield_outlined;
      case 'tip':
        return Icons.lightbulb_outline_rounded;
      default:
        return Icons.notifications_none_rounded;
    }
  }

  Color _getIconColor() {
    switch (notification.type) {
      case 'approval':
        return AppColors.successGreen;
      case 'security':
        return AppColors.warningAmber;
      case 'request':
        return AppColors.darkNavy;
      case 'status':
        return AppColors.steelBlue;
      default:
        return AppColors.darkNavy;
    }
  }

  Color _getIconBgColor() {
    switch (notification.type) {
      case 'approval':
        return AppColors.successBg;
      case 'security':
        return AppColors.warningBg;
      case 'request':
      case 'status':
        return AppColors.softBlueBg;
      default:
        return AppColors.chipBg;
    }
  }

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(
      horizontal: AppPadding.pW16,
      vertical: AppPadding.pH16,
    ),
    decoration: const BoxDecoration(
      color: AppColors.whiteColor,
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    child: SafeArea(
      top: false,
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Handle Bar
            Center(
              child: Container(
                width: 44,
                height: 4,
                decoration: BoxDecoration(
                  color: AppColors.lightGrey,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),

            16.szH,

            // Header Row (Icon + Tag)
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: _getIconBgColor(),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(_getIcon(), color: _getIconColor(), size: 22),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: notification.isRead
                        ? context.colors.surfaceContainerLow
                        : context.colors.secondaryContainer,
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (!notification.isRead) ...[
                        Container(
                          width: 6,
                          height: 6,
                          decoration: const BoxDecoration(
                            color: AppColors.steelBlue,
                            shape: BoxShape.circle,
                          ),
                        ),
                        6.szW,
                      ],
                      Text(
                        notification.isRead
                            ? S.of(context).notificationStatusRead
                            : S.of(context).notificationStatusNew,
                        style: context.textTheme.labelMedium?.copyWith(
                          color: notification.isRead
                              ? context.colors.onSurfaceVariant
                              : context.colors.primary,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            14.szH,

            // Title
            Text(notification.title, style: context.textTheme.titleLarge?.copyWith(fontSize: 18)),

            8.szH,

            // Time Ago
            if (notification.timeAgo != null)
              Row(
                children: [
                  const Icon(
                    Icons.access_time_rounded,
                    size: 14,
                    color: AppColors.greyColor,
                  ),
                  6.szW,
                  Flexible(
                    child: Text(
                      notification.timeAgo!,
                      overflow: TextOverflow.ellipsis,
                      style: context.textTheme.bodySmall,
                    ),
                  ),
                ],
              ),

            16.szH,

            // Body Card
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: context.colors.surface,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: context.colors.outline),
              ),
              child: Text(
                notification.body,
                style: context.textTheme.bodyMedium?.copyWith(height: 1.6),
              ),
            ),

            20.szH,

            // Action Buttons
            Row(
              children: [
                if (notification.actionRoute != null) ...[
                  Expanded(
                    child: CustomButton(
                      text: S.of(context).notificationGoToDetails,
                      height: 46,
                      onPressed: () {
                        Navigator.pop(context);
                        if (notification.actionRoute == 'contact_requests') {
                          unawaited(Go.toNamed(NamedRoutes.myContactRequests));
                        }
                      },
                    ),
                  ),
                  12.szW,
                ],
                Expanded(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(minHeight: 46),
                    child: OutlinedButton(
                      onPressed: () => Navigator.pop(context),
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(color: AppColors.borderGrey),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      child: Text(
                        S.of(context).notificationClose,
                        style: context.textTheme.titleSmall?.copyWith(color: context.colors.onSurfaceVariant),
                      ),
                    ),
                  ),
                ),
              ],
            ),

            10.szH,
          ],
        ),
      ),
    ),
  );
}
