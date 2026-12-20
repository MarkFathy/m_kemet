import 'package:m_kemet/generated/l10n.dart';
import 'package:m_kemet/src/core/widgets/feedback/empty_state.dart';
import 'package:material_ui/material_ui.dart';

class NotificationsEmptyCard extends StatelessWidget {
  const NotificationsEmptyCard({super.key});

  @override
  Widget build(BuildContext context) => EmptyState(
    icon: Icons.notifications_none_rounded,
    title: S.of(context).noNotificationsTitle,
    subtitle: S.of(context).noNotificationsSub,
  );
}
