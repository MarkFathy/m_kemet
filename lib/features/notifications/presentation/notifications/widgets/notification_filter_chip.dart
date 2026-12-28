import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:m_kemet/core/extensions/context_extension.dart';
import 'package:m_kemet/core/extensions/sized_box_helper.dart';
import 'package:m_kemet/features/notifications/presentation/notifications/bloc/notifications_bloc.dart';
import 'package:m_kemet/features/notifications/presentation/notifications/bloc/notifications_event.dart';
import 'package:material_ui/material_ui.dart';

class NotificationFilterChip extends StatelessWidget {
  final int index;
  final String label;
  final int count;
  final bool isSelected;

  const NotificationFilterChip({
    super.key,
    required this.index,
    required this.label,
    required this.count,
    required this.isSelected,
  });

  @override
  Widget build(BuildContext context) => GestureDetector(
    onTap: () => context.read<NotificationsBloc>().add(
      NotificationsEvent.filterChanged(index),
    ),
    child: AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
      decoration: BoxDecoration(
        color: isSelected ? context.colors.primary : context.colors.onPrimary,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(
          color: isSelected ? context.colors.primary : context.colors.outline,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            label,
            style: isSelected
                ? context.textTheme.labelLarge?.copyWith(
                    color: context.colors.onPrimary,
                  )
                : context.textTheme.labelLarge?.copyWith(
                    fontWeight: FontWeight.w500,
                  ),
          ),
          if (count > 0) ...[
            6.szW,
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1),
              decoration: BoxDecoration(
                color: isSelected
                    ? context.colors.onPrimary.withValues(alpha: 0.22)
                    : context.colors.secondaryContainer,
                borderRadius: BorderRadius.circular(999),
              ),
              child: Text(
                count > 99 ? '99+' : count.toString(),
                style: isSelected
                    ? context.textTheme.labelSmall?.copyWith(
                        color: context.colors.onPrimary,
                        fontWeight: FontWeight.w700,
                      )
                    : context.textTheme.labelSmall?.copyWith(
                        color: context.colors.primary,
                        fontWeight: FontWeight.w700,
                      ),
              ),
            ),
          ],
        ],
      ),
    ),
  );
}
