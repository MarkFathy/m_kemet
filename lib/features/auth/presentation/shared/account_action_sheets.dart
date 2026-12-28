import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:m_kemet/core/extensions/context_extension.dart';
import 'package:m_kemet/core/navigation/named_routes.dart';
import 'package:m_kemet/core/navigation/navigator.dart';
import 'package:m_kemet/core/widgets/feedback/custom_snack_bar.dart';
import 'package:m_kemet/core/widgets/sheets/confirm_action_bottom_sheet.dart';
import 'package:m_kemet/features/auth/presentation/shared/auth_l10n_mapper.dart';
import 'package:m_kemet/features/auth/presentation/shared/bloc/auth_bloc.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:material_ui/material_ui.dart';

void showLogoutConfirmationSheet(
  BuildContext context, {
  required String message,
}) {
  final s = S.of(context);
  showConfirmActionBottomSheet(
    context,
    icon: Icons.logout_rounded,
    iconBgColor: context.colors.secondaryContainer,
    iconColor: context.colors.primary,
    title: s.logoutConfirmTitle,
    message: message,
    cancelLabel: s.cancel,
    confirmLabel: s.logout,
    confirmColor: context.colors.primary,
    onConfirm: () async {
      showDialog<void>(
        context: context,
        barrierDismissible: false,
        builder: (dialogContext) => Center(
          child: CircularProgressIndicator(
            color: dialogContext.colors.primary,
          ),
        ),
      );

      await context.read<AuthBloc>().logout();

      if (context.mounted) {
        CustomSnackBar.showSuccess(context, message: s.logoutSuccess);
        Navigator.of(context, rootNavigator: true).pop();
      }
      await Go.offAllNamed(NamedRoutes.userTypeSelection);
    },
  );
}

void showDeleteAccountConfirmationSheet(
  BuildContext context, {
  required String title,
  required String message,
}) {
  final s = S.of(context);
  showConfirmActionBottomSheet(
    context,
    icon: Icons.warning_amber_rounded,
    iconBgColor: context.colors.errorContainer,
    iconColor: context.colors.error,
    title: title,
    message: message,
    cancelLabel: s.cancel,
    confirmLabel: s.confirmDeleteAction,
    confirmColor: context.colors.error,
    onConfirm: () async {
      showDialog<void>(
        context: context,
        barrierDismissible: false,
        builder: (dialogContext) => Center(
          child: CircularProgressIndicator(
            color: dialogContext.colors.error,
          ),
        ),
      );

      final success = await context.read<AuthBloc>().deleteAccount();

      if (context.mounted) {
        Navigator.of(context, rootNavigator: true).pop();
      }

      if (success) {
        if (context.mounted) {
          CustomSnackBar.showSuccess(
            context,
            message: s.deleteAccountSuccess,
          );
        }
        await Go.offAllNamed(NamedRoutes.userTypeSelection);
      } else if (context.mounted) {
        final error =
            context.read<AuthBloc>().state.failure?.toLocalizedMessage(
              context,
            ) ??
            s.deleteAccountFailure;
        CustomSnackBar.showError(context, message: error);
      }
    },
  );
}
