import 'package:flutter/services.dart';
import 'package:m_kemet/src/core/extensions/context_extension.dart';
import 'package:m_kemet/src/core/responsive/responsive.dart';
import 'package:m_kemet/src/core/theme/status_bar_and_orientations_theme.dart';
import 'package:material_ui/material_ui.dart';

class AppScaffold extends StatelessWidget {
  final Widget body;
  final PreferredSizeWidget? appBar;
  final Widget? floatingActionButton;
  final Widget? bottomNavigationBar;
  final Color? backgroundColor;
  final bool safeTop;
  final bool safeBottom;
  final bool extendBody;

  /// Maximum width of the body content on tablet/expanded screens.
  final double maxContentWidth;

  const AppScaffold({
    required this.body,
    super.key,
    this.appBar,
    this.floatingActionButton,
    this.bottomNavigationBar,
    this.backgroundColor,
    this.safeTop = false,
    this.safeBottom = true,
    this.extendBody = false,
    this.maxContentWidth = Responsive.contentMaxWidth,
  });

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.sizeOf(context).width;
    final horizontalPadding = Responsive.scaffoldHorizontalPadding(screenWidth);
    final constrainedBody = ResponsiveConstrainedBox(
      maxWidth: maxContentWidth,
      child: body,
    );

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: AppStatusBarAndOrientationsTheme.systemUiOverlayStyle,
      child: Scaffold(
        backgroundColor: backgroundColor ?? context.colors.surface,
        appBar: appBar,
        floatingActionButton: floatingActionButton,
        extendBody: extendBody,
        body: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: horizontalPadding,
            vertical: 12,
          ),
          child: SafeArea(
            top: safeTop,
            bottom: !extendBody && safeBottom,
            child: constrainedBody,
          ),
        ),
        bottomNavigationBar: bottomNavigationBar != null
            ? SafeArea(
                top: false,
                bottom: safeBottom,
                child: bottomNavigationBar!,
              )
            : null,
      ),
    );
  }
}
