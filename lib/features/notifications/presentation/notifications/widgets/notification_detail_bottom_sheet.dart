import 'dart:async';

import 'package:m_kemet/core/extensions/context_extension.dart';
import 'package:m_kemet/core/extensions/sized_box_helper.dart';
import 'package:m_kemet/core/navigation/named_routes.dart';
import 'package:m_kemet/core/navigation/navigator.dart';
import 'package:m_kemet/core/theme/app_sizes.dart';
import 'package:m_kemet/core/widgets/buttons/custom_button.dart';
import 'package:m_kemet/core/widgets/sheets/bottom_sheet_drag_handle.dart';
import 'package:m_kemet/features/notifications/domain/entities/notifications/notification_entity.dart';
import 'package:m_kemet/features/notifications/presentation/shared/notification_display_mapper.dart';
import 'package:m_kemet/generated/l10n.dart';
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
    backgroundColor: context.colors.onPrimary,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder: (_) => NotificationDetailBottomSheet(notification: notification),
  );

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(
      horizontal: AppPadding.pW16,
      vertical: AppPadding.pH16,
    ),
    child: SafeArea(
      top: false,
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Center(child: BottomSheetDragHandle(width: 44)),
            16.szH,
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: notification.iconBgColor(context),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(
                    notification.displayIcon,
                    color: notification.iconColor(context),
                    size: 22,
                  ),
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
                          decoration: BoxDecoration(
                            color: context.colors.secondary,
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
            Text(
              notification.localizedTitle(context),
              style: context.textTheme.titleLarge,
            ),
            8.szH,
            Row(
              spacing: 6,
              children: [
                Icon(
                  Icons.access_time_rounded,
                  size: 14,
                  color: context.colors.onSurfaceVariant,
                ),
                Flexible(
                  child: Text(
                    notification.localizedTimeAgo(context),
                    overflow: TextOverflow.ellipsis,
                    style: context.textTheme.bodySmall,
                  ),
                ),
              ],
            ),
            16.szH,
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
                        side: BorderSide(color: context.colors.outline),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      child: Text(
                        S.of(context).notificationClose,
                        style: context.textTheme.titleSmall?.copyWith(
                          color: context.colors.onSurfaceVariant,
                        ),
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
