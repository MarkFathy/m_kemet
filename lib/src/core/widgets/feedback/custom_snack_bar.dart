import 'package:m_kemet/src/core/extensions/context_extension.dart';
import 'package:m_kemet/src/core/extensions/sized_box_helper.dart';
import 'package:m_kemet/src/core/theme/color_manager.dart';
import 'package:material_ui/material_ui.dart';

enum SnackBarType { success, error, warning, info }

class CustomSnackBar {
  static void show(
    BuildContext context, {
    required String message,
    SnackBarType type = SnackBarType.error,
    Duration duration = const Duration(seconds: 4),
  }) {
    final theme = _getSnackBarTheme(context, type);

    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        duration: duration,
        elevation: 6,
        behavior: SnackBarBehavior.floating,
        margin: const EdgeInsets.all(16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        backgroundColor: theme.backgroundColor,
        content: Row(
          children: [
            Icon(theme.icon, color: theme.iconColor, size: 24),
            12.szW,
            Expanded(
              child: Text(
                message,
                style: context.textTheme.bodyMedium?.copyWith(
                  color: theme.foregroundColor,
                  fontWeight: FontWeight.w500,
                ),
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }

  static void showError(
    BuildContext context, {
    required String message,
    Duration duration = const Duration(seconds: 4),
  }) {
    show(context, message: message, duration: duration);
  }

  static void showSuccess(
    BuildContext context, {
    required String message,
    Duration duration = const Duration(seconds: 4),
  }) {
    show(
      context,
      message: message,
      type: SnackBarType.success,
      duration: duration,
    );
  }

  static void showWarning(
    BuildContext context, {
    required String message,
    Duration duration = const Duration(seconds: 4),
  }) {
    show(
      context,
      message: message,
      type: SnackBarType.warning,
      duration: duration,
    );
  }

  static void showInfo(
    BuildContext context, {
    required String message,
    Duration duration = const Duration(seconds: 4),
  }) {
    show(
      context,
      message: message,
      type: SnackBarType.info,
      duration: duration,
    );
  }

  static _SnackBarThemeData _getSnackBarTheme(
    BuildContext context,
    SnackBarType type,
  ) {
    switch (type) {
      case SnackBarType.success:
        return _SnackBarThemeData(
          backgroundColor: context.statusColors.successContainer,
          foregroundColor: context.colors.onSurface,
          icon: Icons.check_circle_outline_rounded,
          iconColor: context.statusColors.success,
        );
      case SnackBarType.warning:
        return const _SnackBarThemeData(
          backgroundColor: AppColors.warningAmber,
          foregroundColor: AppColors.whiteColor,
          icon: Icons.warning_amber_rounded,
          iconColor: AppColors.whiteColor,
        );
      case SnackBarType.info:
        return _SnackBarThemeData(
          backgroundColor: context.colors.secondary,
          foregroundColor: context.colors.onPrimary,
          icon: Icons.info_outline_rounded,
          iconColor: context.colors.onPrimary,
        );
      case SnackBarType.error:
        return _SnackBarThemeData(
          backgroundColor: context.colors.error,
          foregroundColor: context.colors.onPrimary,
          icon: Icons.error_outline_rounded,
          iconColor: context.colors.onPrimary,
        );
    }
  }
}

class _SnackBarThemeData {
  final Color backgroundColor;
  final Color foregroundColor;
  final IconData icon;
  final Color iconColor;

  const _SnackBarThemeData({
    required this.backgroundColor,
    required this.foregroundColor,
    required this.icon,
    required this.iconColor,
  });
}
