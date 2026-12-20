import 'package:m_kemet/src/core/extensions/context_extension.dart';
import 'package:m_kemet/src/core/theme/app_sizes.dart';
import 'package:m_kemet/src/core/theme/color_manager.dart';
import 'package:material_ui/material_ui.dart';

class FloatingNavItem {
  final IconData icon;
  final IconData? activeIcon;
  final String label;

  const FloatingNavItem({
    required this.icon,
    required this.label,
    this.activeIcon,
  });
}

class FloatingBottomNavBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;
  final List<FloatingNavItem> items;
  final bool isDarkTheme;

  const FloatingBottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
    required this.items,
    this.isDarkTheme = false,
  });

  static const Duration _animationDuration = Duration(milliseconds: 320);
  static const Curve _animationCurve = Curves.easeOutCubic;

  @override
  Widget build(BuildContext context) {
    final bgColor = isDarkTheme ? context.colors.primary : context.colors.onPrimary;
    final borderColor = isDarkTheme
        ? context.colors.onPrimary.withValues(alpha: 0.15)
        : context.colors.outline;
    final selectedPillColor = isDarkTheme
        ? context.colors.primary.withValues(alpha: 0.35)
        : context.colors.secondaryContainer;
    final selectedTextColor = isDarkTheme
        ? context.colors.tertiary
        : context.colors.primary;
    final unselectedColor = isDarkTheme
        ? AppColors.lightGrey
        : context.colors.onSurfaceVariant;

    final count = items.length;
    // Items are laid out with equal widths, so aligning the pill edge-to-edge
    // with -1..1 range lines it up exactly with the selected slot.
    final pillAlignment = count > 1
        ? AlignmentDirectional(-1 + (2 * currentIndex) / (count - 1), 0)
        : AlignmentDirectional.center;

    return RepaintBoundary(
      child: Align(
        alignment: Alignment.bottomCenter,
        heightFactor: 1.0,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 520),
          child: Container(
            margin: const EdgeInsets.only(left: 16, right: 16, bottom: 12),
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
            decoration: BoxDecoration(
              color: bgColor,
              borderRadius: BorderRadius.circular(AppCircular.r20),
              border: Border.all(color: borderColor),
            ),
            child: Stack(
              children: [
                Positioned.fill(
                  child: AnimatedAlign(
                    duration: _animationDuration,
                    curve: _animationCurve,
                    alignment: pillAlignment,
                    child: FractionallySizedBox(
                      widthFactor: 1 / count,
                      heightFactor: 1,
                      child: Container(
                        decoration: BoxDecoration(
                          color: selectedPillColor,
                          borderRadius: BorderRadius.circular(999),
                        ),
                      ),
                    ),
                  ),
                ),
                Row(
                  children: List.generate(count, (index) {
                    final isSelected = currentIndex == index;
                    final item = items[index];

                    return Expanded(
                      child: GestureDetector(
                        onTap: () => onTap(index),
                        behavior: HitTestBehavior.opaque,
                        child: TweenAnimationBuilder<double>(
                          tween: Tween(end: isSelected ? 1 : 0),
                          duration: _animationDuration,
                          curve: _animationCurve,
                          builder: (context, selectedProgress, _) {
                            final color = Color.lerp(
                              unselectedColor,
                              selectedTextColor,
                              selectedProgress,
                            );

                            return Container(
                              constraints: const BoxConstraints(minHeight: 52),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 4,
                                vertical: 6,
                              ),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Transform.scale(
                                    scale: 1 + 0.08 * selectedProgress,
                                    child: Icon(
                                      isSelected
                                          ? (item.activeIcon ?? item.icon)
                                          : item.icon,
                                      size: 22,
                                      color: color,
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    item.label,
                                    maxLines: 2,
                                    textAlign: TextAlign.center,
                                    overflow: TextOverflow.ellipsis,
                                    style: context.textTheme.labelMedium?.copyWith(
                                      height: 1.2,
                                      color: color,
                                    ),
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                      ),
                    );
                  }),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
