import 'package:m_kemet/core/extensions/context_extension.dart';
import 'package:m_kemet/features/notifications/presentation/notifications/widgets/notification_bell_button.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:material_ui/material_ui.dart';

class JobSeekerProfileHeader extends StatelessWidget {
  const JobSeekerProfileHeader({super.key});

  @override
  Widget build(BuildContext context) => Row(
    spacing: 8,
    children: [
      Expanded(
        child: Text(
          S.of(context).candidateProfileTitle,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: context.textTheme.titleLarge,
        ),
      ),
      const NotificationBellButton(),
    ],
  );
}
