import 'package:m_kemet/src/core/extensions/context_extension.dart';
import 'package:material_ui/material_ui.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class OnboardingDotsIndicator extends StatelessWidget {
  final PageController controller;
  final int count;

  const OnboardingDotsIndicator({
    required this.controller,
    required this.count,
    super.key,
  });

  @override
  Widget build(BuildContext context) => SmoothPageIndicator(
    controller: controller,
    count: count,
    effect: ExpandingDotsEffect(
      activeDotColor: context.colors.primary,
      dotColor: context.colors.onSurfaceVariant.withValues(alpha: 0.4),
      dotHeight: 8,
      dotWidth: 8,
      expansionFactor: 3,
      spacing: 8,
    ),
  );
}
