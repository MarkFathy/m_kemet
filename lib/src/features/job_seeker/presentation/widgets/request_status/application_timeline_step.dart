import 'package:m_kemet/src/core/extensions/context_extension.dart';
import 'package:m_kemet/src/core/extensions/sized_box_helper.dart';
import 'package:m_kemet/src/core/theme/color_manager.dart';
import 'package:material_ui/material_ui.dart';

class ApplicationTimelineStep extends StatelessWidget {
  final String stepNum;
  final String title;
  final String subtitle;
  final bool isCompleted;
  final bool isActive;

  const ApplicationTimelineStep({
    super.key,
    required this.stepNum,
    required this.title,
    required this.subtitle,
    required this.isCompleted,
    required this.isActive,
  });

  @override
  Widget build(BuildContext context) {
    final circleBg = isCompleted
        ? context.statusColors.success
        : isActive
        ? context.statusColors.warning
        : context.colors.outline;

    final Widget innerWidget = isCompleted
        ? const Icon(Icons.check_rounded, color: AppColors.whiteColor, size: 14)
        : Text(
            stepNum,
            style: const TextStyle(
              color: AppColors.whiteColor,
              fontWeight: FontWeight.bold,
              fontSize: 12,
            ),
          );

    return Row(
      children: [
        Container(
          width: 26,
          height: 26,
          decoration: BoxDecoration(color: circleBg, shape: BoxShape.circle),
          child: Center(child: innerWidget),
        ),
        12.szW,
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: isActive
                    ? context.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700)
                    : isCompleted
                    ? context.textTheme.titleSmall
                    : context.textTheme.titleSmall?.copyWith(color: context.colors.onSurfaceVariant, fontWeight: FontWeight.w500),
              ),
              2.szH,
              Text(subtitle, style: context.textTheme.bodySmall),
            ],
          ),
        ),
      ],
    );
  }
}

class ApplicationTimelineDivider extends StatelessWidget {
  final bool isCompleted;

  const ApplicationTimelineDivider({super.key, required this.isCompleted});

  @override
  Widget build(BuildContext context) => Container(
    margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
    alignment: AlignmentDirectional.centerStart,
    height: 20,
    child: VerticalDivider(
      thickness: 2,
      color: isCompleted ? context.statusColors.success : context.colors.outline,
    ),
  );
}
