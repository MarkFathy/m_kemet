import 'package:flutter_animate/flutter_animate.dart';
import 'package:m_kemet/core/extensions/context_extension.dart';
import 'package:m_kemet/core/extensions/sized_box_helper.dart';
import 'package:m_kemet/features/onboarding/domain/entities/onboarding/onboarding_entity.dart';
import 'package:m_kemet/features/onboarding/presentation/shared/onboarding_l10n_mapper.dart';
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
              Image.asset(
                    item.imagePath,
                    height: imageHeight,
                    fit: BoxFit.contain,
                  )
                  .animate()
                  .scale(duration: 800.ms, curve: Curves.easeOutBack)
                  .fadeIn(duration: 600.ms),
              28.szH,
              Text(
                    item.localizedTitle(context),
                    textAlign: TextAlign.center,
                    style: context.textTheme.headlineMedium?.copyWith(
                      height: 1.3,
                    ),
                  )
                  .animate()
                  .fadeIn(delay: 200.ms, duration: 600.ms)
                  .slideY(begin: 0.3, end: 0, delay: 200.ms, duration: 600.ms),
              16.szH,
              Text(
                    item.localizedSubTitle(context),
                    textAlign: TextAlign.center,
                    style: context.textTheme.bodyLarge?.copyWith(
                      color: context.colors.onSurfaceVariant,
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
