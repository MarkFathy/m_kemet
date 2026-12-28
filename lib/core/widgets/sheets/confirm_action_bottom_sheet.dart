import 'package:m_kemet/core/extensions/context_extension.dart';
import 'package:m_kemet/core/extensions/sized_box_helper.dart';
import 'package:m_kemet/core/widgets/sheets/bottom_sheet_drag_handle.dart';
import 'package:material_ui/material_ui.dart';

/// A standardized bottom sheet for destructive or important confirmation actions.
///
/// Displays: drag handle → icon badge → title → message → [Cancel | Confirm] buttons.
///
/// Usage:
/// ```dart
/// showConfirmActionBottomSheet(
///   context,
///   icon: Icons.logout_rounded,
///   iconBgColor: AppColors.softBlueBg,
///   iconColor: AppColors.darkNavy,
///   title: S.of(context).logoutConfirmTitle,
///   message: S.of(context).logoutConfirmMsg,
///   cancelLabel: S.of(context).cancel,
///   confirmLabel: S.of(context).logout,
///   confirmColor: AppColors.darkNavy,
///   onConfirm: () => Go.offAllNamed(NamedRoutes.userTypeSelection),
/// );
/// ```
void showConfirmActionBottomSheet(
  BuildContext context, {
  required IconData icon,
  required Color iconBgColor,
  required Color iconColor,
  required String title,
  required String message,
  required String cancelLabel,
  required String confirmLabel,
  required Color confirmColor,
  required VoidCallback onConfirm,
}) {
  showModalBottomSheet<void>(
    context: context,
    backgroundColor: context.colors.onPrimary,
    isScrollControlled: true,
    builder: (_) => _ConfirmActionBottomSheet(
      icon: icon,
      iconBgColor: iconBgColor,
      iconColor: iconColor,
      title: title,
      message: message,
      cancelLabel: cancelLabel,
      confirmLabel: confirmLabel,
      confirmColor: confirmColor,
      onConfirm: onConfirm,
    ),
  );
}

class _ConfirmActionBottomSheet extends StatelessWidget {
  final IconData icon;
  final Color iconBgColor;
  final Color iconColor;
  final String title;
  final String message;
  final String cancelLabel;
  final String confirmLabel;
  final Color confirmColor;
  final VoidCallback onConfirm;

  const _ConfirmActionBottomSheet({
    required this.icon,
    required this.iconBgColor,
    required this.iconColor,
    required this.title,
    required this.message,
    required this.cancelLabel,
    required this.confirmLabel,
    required this.confirmColor,
    required this.onConfirm,
  });

  @override
  Widget build(BuildContext context) => SafeArea(
    top: false,
    child: SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const BottomSheetDragHandle(width: 44),

          16.szH,

          // Icon Badge
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: iconBgColor,
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: iconColor, size: 32),
          ),

          14.szH,

          Text(
            title,
            textAlign: TextAlign.center,
            style: context.textTheme.titleLarge,
          ),

          8.szH,

          Text(
            message,
            textAlign: TextAlign.center,
            style: context.textTheme.bodyMedium?.copyWith(
              color: context.colors.onSurfaceVariant,
              height: 1.5,
            ),
          ),

          24.szH,

          // Action Buttons
          Row(
            spacing: 12,
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () => Navigator.pop(context),
                  style: OutlinedButton.styleFrom(
                    side: BorderSide(color: context.colors.outline),
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: Text(
                    cancelLabel,
                    style: context.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
              Expanded(
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context);
                    onConfirm();
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: confirmColor,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                  ),
                  child: Text(
                    confirmLabel,
                    style: context.textTheme.titleSmall?.copyWith(
                      color: context.colors.onPrimary,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
            ],
          ),

          10.szH,
        ],
      ),
    ),
  );
}
