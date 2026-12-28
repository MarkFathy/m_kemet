import 'package:m_kemet/core/extensions/context_extension.dart';
import 'package:m_kemet/features/notifications/domain/entities/notifications/notification_entity.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:material_ui/material_ui.dart';

extension NotificationDisplay on NotificationEntity {
  IconData get displayIcon => switch (type) {
    'request' => Icons.work_outline_rounded,
    'approval' => Icons.verified_rounded,
    'status' => Icons.swap_horiz_rounded,
    'security' => Icons.shield_outlined,
    'tip' => Icons.lightbulb_outline_rounded,
    _ => Icons.notifications_none_rounded,
  };

  Color iconColor(BuildContext context) => switch (type) {
    'approval' => context.statusColors.success,
    'security' => context.statusColors.warning,
    'status' => context.colors.secondary,
    _ => context.colors.primary,
  };

  Color iconBgColor(BuildContext context) => switch (type) {
    'approval' => context.statusColors.successContainer,
    'security' => context.statusColors.warningContainer,
    'request' || 'status' => context.colors.secondaryContainer,
    _ => context.colors.surfaceContainerLow,
  };

  String localizedTitle(BuildContext context) =>
      title.isNotEmpty ? title : S.of(context).notificationsTitle;

  String localizedTimeAgo(BuildContext context) {
    if (timeAgo != null && timeAgo!.isNotEmpty) return timeAgo!;
    final diff = DateTime.now().difference(createdAt);
    final isEn = Localizations.localeOf(context).languageCode == 'en';
    if (diff.inSeconds < 60) return isEn ? 'Just now' : 'الآن';
    if (diff.inMinutes < 60) {
      final m = diff.inMinutes;
      if (isEn) return m == 1 ? '1 min ago' : '$m mins ago';
      if (m == 1) return 'منذ دقيقة';
      if (m == 2) return 'منذ دقيقتين';
      if (m <= 10) return 'منذ $m دقائق';
      return 'منذ $m دقيقة';
    }
    if (diff.inHours < 24) {
      final h = diff.inHours;
      if (isEn) return h == 1 ? '1 hour ago' : '$h hours ago';
      if (h == 1) return 'منذ ساعة';
      if (h == 2) return 'منذ ساعتين';
      if (h <= 10) return 'منذ $h ساعات';
      return 'منذ $h ساعة';
    }
    if (diff.inDays < 7) {
      final d = diff.inDays;
      if (isEn) return d == 1 ? 'Yesterday' : '$d days ago';
      if (d == 1) return 'أمس';
      if (d == 2) return 'منذ يومين';
      if (d <= 10) return 'منذ $d أيام';
      return 'منذ $d يوم';
    }
    return '${createdAt.day}/${createdAt.month}/${createdAt.year}';
  }
}
