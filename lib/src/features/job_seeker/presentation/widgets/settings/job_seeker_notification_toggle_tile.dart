import 'package:m_kemet/generated/l10n.dart';
import 'package:m_kemet/src/core/extensions/context_extension.dart';
import 'package:m_kemet/src/core/extensions/sized_box_helper.dart';
import 'package:m_kemet/src/core/theme/color_manager.dart';
import 'package:material_ui/material_ui.dart';

class JobSeekerNotificationToggleTile extends StatelessWidget {
  final bool value;
  final ValueChanged<bool> onChanged;

  const JobSeekerNotificationToggleTile({
    super.key,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: context.colors.onPrimary,
      borderRadius: BorderRadius.circular(12),
      border: Border.all(color: context.colors.outline),
    ),
    child: Row(
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: context.colors.secondaryContainer,
            borderRadius: BorderRadius.circular(8),
          ),
          child: const Icon(
            Icons.notifications_active_outlined,
            color: AppColors.darkNavy,
            size: 22,
          ),
        ),
        12.szW,
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                S.of(context).notificationsToggleTitle,
                style: context.textTheme.titleMedium,
              ),
              4.szH,
              Text(
                S.of(context).notificationsToggleSub,
                style: context.textTheme.labelLarge?.copyWith(color: context.colors.onSurfaceVariant, fontWeight: FontWeight.w400),
              ),
            ],
          ),
        ),
        Switch(
          value: value,
          activeTrackColor: AppColors.switchActiveTrack,
          activeThumbColor: context.colors.primary,
          inactiveTrackColor: AppColors.switchInactiveTrack,
          inactiveThumbColor: AppColors.switchInactiveThumb,
          onChanged: onChanged,
        ),
      ],
    ),
  );
}
