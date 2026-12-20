import 'package:flutter/foundation.dart';
import 'package:m_kemet/src/core/extensions/context_extension.dart';
import 'package:m_kemet/src/core/navigation/navigator.dart';
import 'package:material_ui/material_ui.dart';
import 'package:upgrader/upgrader.dart';

class AppUpgradeAlert extends StatelessWidget {
  final Widget child;

  const AppUpgradeAlert({super.key, required this.child});

  static final Upgrader _upgrader = Upgrader(
    debugLogging: kDebugMode,
    durationUntilAlertAgain: const Duration(days: 1),
  );

  @override
  Widget build(BuildContext context) => Theme(
    data: Theme.of(context).copyWith(
      dialogTheme: DialogThemeData(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: context.colors.secondary,
          textStyle: context.textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    ),
    child: UpgradeAlert(
      upgrader: _upgrader,
      // Sits above the Navigator (MaterialApp.builder), so the dialog
      // context must be resolved through the navigator key.
      navigatorKey: Go.navigatorKey,
      barrierDismissible: true,
      showIgnore: false,
      cupertinoButtonTextStyle: context.textTheme.titleSmall?.copyWith(
        color: context.colors.secondary,
        fontWeight: FontWeight.w700,
      ),
      child: child,
    ),
  );
}
