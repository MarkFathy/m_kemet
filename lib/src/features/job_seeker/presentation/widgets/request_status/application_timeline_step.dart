import 'package:m_kemet/src/config/res/color_manager.dart';
import 'package:m_kemet/src/config/res/font_manager.dart';
import 'package:m_kemet/src/config/res/text_style_extensions.dart';
import 'package:m_kemet/src/core/extensions/sized_box_helper.dart';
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
        ? AppColors.successGreen
        : isActive
        ? AppColors.warningAmber
        : AppColors.borderGrey;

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
                    ? getTextStyle().darkNavy.w700.s14
                    : isCompleted
                    ? getTextStyle().darkNavy.w600.s14
                    : getTextStyle().greyColor.w500.s14,
              ),
              2.szH,
              Text(subtitle, style: getTextStyle().greyColor.w400.s12),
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
      color: isCompleted ? AppColors.successGreen : AppColors.borderGrey,
    ),
  );
}
