import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:m_kemet/src/config/res/color_manager.dart';
import 'package:m_kemet/src/config/res/font_manager.dart';
import 'package:m_kemet/src/config/res/text_style_extensions.dart';
import 'package:m_kemet/src/core/extensions/sized_box_helper.dart';
import 'package:m_kemet/src/features/notifications/presentation/bloc/notifications_bloc.dart';
import 'package:m_kemet/src/features/notifications/presentation/bloc/notifications_event.dart';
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
      NotificationsFilterChanged(index),
    ),
    child: AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
      decoration: BoxDecoration(
        color: isSelected ? AppColors.darkNavy : AppColors.whiteColor,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(
          color: isSelected ? AppColors.darkNavy : AppColors.borderGrey,
          width: 1,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            label,
            style: isSelected
                ? getTextStyle().whiteColor.w600.s13
                : getTextStyle().darkNavy.w500.s13,
          ),
          if (count > 0) ...[
            6.szW,
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1),
              decoration: BoxDecoration(
                color: isSelected
                    ? AppColors.whiteColor.withValues(alpha: 0.22)
                    : AppColors.softBlueBg,
                borderRadius: BorderRadius.circular(999),
              ),
              child: Text(
                count > 99 ? '99+' : count.toString(),
                style: isSelected
                    ? getTextStyle().whiteColor.w700.s11
                    : getTextStyle().darkNavy.w700.s11,
              ),
            ),
          ],
        ],
      ),
    ),
  );
}
