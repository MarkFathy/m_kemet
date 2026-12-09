import 'package:flutter_animate/flutter_animate.dart';
import 'package:m_kemet/src/config/res/font_manager.dart';
import 'package:m_kemet/src/config/res/text_style_extensions.dart';
import 'package:m_kemet/src/core/extensions/sized_box_helper.dart';
import 'package:m_kemet/src/features/onboarding/domain/entities/onboarding_entity.dart';
import 'package:material_ui/material_ui.dart';

class OnboardingPageItem extends StatelessWidget {
  final OnboardingEntity item;

  const OnboardingPageItem({required this.item, super.key});

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, constraints) {
      final imageHeight = (constraints.maxHeight * 0.42).clamp(120.0, 260.0);

      return SingleChildScrollView(
        padding: EdgeInsets.zero,
        child: ConstrainedBox(
          constraints: BoxConstraints(minHeight: constraints.maxHeight),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Asset Image with float/fade animation
              Image.asset(
                    item.imagePath,
                    height: imageHeight,
                    fit: BoxFit.contain,
                  )
                  .animate()
                  .scale(duration: 800.ms, curve: Curves.easeOutBack)
                  .fadeIn(duration: 600.ms),

              28.szH,

              // Title
              Text(
                    item.title,
                    textAlign: TextAlign.center,
                    style: getTextStyle().darkNavy.w700.s28.copyWith(
                      height: 1.3,
                    ),
                  )
                  .animate()
                  .fadeIn(delay: 200.ms, duration: 600.ms)
                  .slideY(begin: 0.3, end: 0, delay: 200.ms, duration: 600.ms),

              16.szH,

              // Subtitle / Description
              Text(
                    item.subTitle,
                    textAlign: TextAlign.center,
                    style: getTextStyle().greyColor.w400.s16.copyWith(
                      height: 1.5,
                    ),
                  )
                  .animate()
                  .fadeIn(delay: 400.ms, duration: 600.ms)
                  .slideY(begin: 0.3, end: 0, delay: 400.ms, duration: 600.ms),
            ],
          ),
        ),
      );
    },
  );
}
