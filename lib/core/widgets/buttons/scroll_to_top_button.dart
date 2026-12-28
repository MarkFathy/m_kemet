import 'package:flutter/foundation.dart';
import 'package:m_kemet/core/extensions/context_extension.dart';
import 'package:material_ui/material_ui.dart';

class ScrollToTopButton extends StatelessWidget {
  final ValueListenable<bool> visibleListenable;
  final VoidCallback onPressed;

  const ScrollToTopButton({
    required this.visibleListenable,
    required this.onPressed,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final icon = SizedBox(
      width: 46,
      height: 46,
      child: Icon(
        Icons.keyboard_arrow_up_rounded,
        color: context.colors.onPrimary,
        size: 28,
      ),
    );

    return ValueListenableBuilder<bool>(
      valueListenable: visibleListenable,
      child: icon,
      builder: (context, show, child) => RepaintBoundary(
        child: IgnorePointer(
          ignoring: !show,
          child: AnimatedScale(
            scale: show ? 1.0 : 0.0,
            duration: const Duration(milliseconds: 250),
            curve: Curves.easeOutBack,
            child: AnimatedOpacity(
              opacity: show ? 1.0 : 0.0,
              duration: const Duration(milliseconds: 200),
              child: Material(
                color: context.colors.primary,
                shape: const CircleBorder(),
                clipBehavior: Clip.antiAlias,
                child: InkWell(
                  onTap: show ? onPressed : null,
                  child: child,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
