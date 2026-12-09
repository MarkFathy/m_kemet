import 'package:m_kemet/src/config/res/app_sizes.dart';
import 'package:m_kemet/src/config/res/color_manager.dart';
import 'package:m_kemet/src/config/res/font_manager.dart';
import 'package:m_kemet/src/config/res/text_style_extensions.dart';
import 'package:m_kemet/src/core/extensions/sized_box_helper.dart';
import 'package:m_kemet/src/features/notifications/domain/entities/notification_entity.dart';
import 'package:material_ui/material_ui.dart';

class NotificationCard extends StatelessWidget {
  final NotificationEntity notification;
  final VoidCallback onTap;
  final VoidCallback? onDelete;

  const NotificationCard({
    super.key,
    required this.notification,
    required this.onTap,
    this.onDelete,
  });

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
  Widget build(BuildContext context) => DecoratedBox(
    decoration: BoxDecoration(
      color: AppColors.whiteColor,
      borderRadius: BorderRadius.circular(12),
      border: Border.all(
        color: notification.isRead ? AppColors.borderGrey : AppColors.skyBlue,
        width: notification.isRead ? 1 : 1.5,
      ),
    ),
    child: Material(
      color: Colors.transparent,
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(AppPadding.pW12),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Category Icon
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: _getIconBgColor(),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(_getIcon(), color: _getIconColor(), size: 22),
              ),

              12.szW,

              // Text Content
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            notification.title,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: getTextStyle().darkNavy.s15.copyWith(
                              fontWeight: notification.isRead
                                  ? FontWeight.w600
                                  : FontWeight.w700,
                            ),
                          ),
                        ),
                        if (!notification.isRead) ...[
                          6.szW,
                          Container(
                            width: 8,
                            height: 8,
                            decoration: const BoxDecoration(
                              color: AppColors.steelBlue,
                              shape: BoxShape.circle,
                            ),
                          ),
                        ],
                      ],
                    ),

                    6.szH,

                    Text(
                      notification.body,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: getTextStyle().greyColor.w400.s13.copyWith(
                        height: 1.4,
                      ),
                    ),

                    8.szH,

                    // Time stamp
                    if (notification.timeAgo != null)
                      Row(
                        children: [
                          const Icon(
                            Icons.access_time_rounded,
                            size: 12,
                            color: AppColors.greyColor,
                          ),
                          4.szW,
                          Text(
                            notification.timeAgo!,
                            style: getTextStyle().greyColor.w400.s12,
                          ),
                        ],
                      ),
                  ],
                ),
              ),

              8.szW,

              // Forward Arrow
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Transform.flip(
                  flipX: Directionality.of(context) == TextDirection.rtl,
                  child: const Icon(
                    Icons.arrow_forward_ios_rounded,
                    size: 14,
                    color: AppColors.lightGrey,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}
