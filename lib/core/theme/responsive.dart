import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

/// Semantic viewport width classes derived from actual available width.
enum WindowSizeClass {
  /// Width below 360 logical pixels.
  compactPhone,

  /// Width from 360 to below 600 logical pixels.
  standardPhone,

  /// Width from 600 to below 840 logical pixels.
  tablet,

  /// Width of 840 logical pixels and above.
  expanded,
}

/// Centralized native Flutter responsive breakpoints and layout constraints.
abstract final class Responsive {
  static const double compactPhoneMax = 360.0;
  static const double standardPhoneMax = 600.0;
  static const double tabletMax = 840.0;

  /// Readable content widths for centered layouts on tablet/expanded screens.
  static const double formMaxWidth = 540.0;
  static const double contentMaxWidth = 720.0;
  static const double wideContentMaxWidth = 960.0;
  static const double modalMaxWidth = 560.0;

  static WindowSizeClass sizeClassForWidth(double width) {
    if (width < compactPhoneMax) return WindowSizeClass.compactPhone;
    if (width < standardPhoneMax) return WindowSizeClass.standardPhone;
    if (width < tabletMax) return WindowSizeClass.tablet;
    return WindowSizeClass.expanded;
  }

  static WindowSizeClass sizeClassOf(BuildContext context) =>
      sizeClassForWidth(MediaQuery.sizeOf(context).width);

  static bool isCompactPhone(double width) => width < compactPhoneMax;

  static bool isTabletOrWider(double width) => width >= standardPhoneMax;

  /// Adaptive outer horizontal inset for screen scaffolds.
  static double scaffoldHorizontalPadding(double width) =>
      switch (sizeClassForWidth(width)) {
        WindowSizeClass.compactPhone => 8.0,
        WindowSizeClass.standardPhone => 12.0,
        WindowSizeClass.tablet => 24.0,
        WindowSizeClass.expanded => 32.0,
      };

  /// Horizontal inset that centers content within [maxWidth] on wide screens
  /// while keeping at least [scaffoldHorizontalPadding] on smaller viewports.
  static double contentHorizontalPadding(
    double viewportWidth, {
    double maxWidth = contentMaxWidth,
  }) => math.max(
    scaffoldHorizontalPadding(viewportWidth),
    (viewportWidth - maxWidth) / 2,
  );

  /// Suggested grid column count for card lists based on available width.
  static int gridColumnsForWidth(double width) =>
      switch (sizeClassForWidth(width)) {
        WindowSizeClass.compactPhone => 1,
        WindowSizeClass.standardPhone => 1,
        WindowSizeClass.tablet => 2,
        WindowSizeClass.expanded => 3,
      };
}

/// Centers [child] and caps its width on tablet/expanded viewports.
class ResponsiveConstrainedBox extends StatelessWidget {
  final Widget child;
  final double maxWidth;

  const ResponsiveConstrainedBox({
    super.key,
    required this.child,
    this.maxWidth = Responsive.contentMaxWidth,
  });

  @override
  Widget build(BuildContext context) => Align(
    alignment: Alignment.topCenter,
    child: ConstrainedBox(
      constraints: BoxConstraints(maxWidth: maxWidth),
      child: child,
    ),
  );
}
