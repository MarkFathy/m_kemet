import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:m_kemet/core/extensions/context_extension.dart';
import 'package:m_kemet/core/extensions/sized_box_helper.dart';
import 'package:m_kemet/core/navigation/named_routes.dart';
import 'package:m_kemet/core/navigation/navigator.dart';
import 'package:m_kemet/core/theme/app_sizes.dart';
import 'package:m_kemet/core/utils/validators.dart';
import 'package:m_kemet/core/widgets/buttons/custom_button.dart';
import 'package:m_kemet/core/widgets/feedback/custom_snack_bar.dart';
import 'package:m_kemet/core/widgets/inputs/default_text_field.dart';
import 'package:m_kemet/core/widgets/sheets/bottom_sheet_drag_handle.dart';
import 'package:m_kemet/features/auth/presentation/shared/auth_l10n_mapper.dart';
import 'package:m_kemet/features/auth/presentation/shared/bloc/auth_bloc.dart';
import 'package:m_kemet/features/auth/presentation/shared/bloc/auth_state.dart';
import 'package:m_kemet/features/user_type_selection/domain/entities/user_type/user_type.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:material_ui/material_ui.dart';

class NewPasswordBottomSheet extends StatefulWidget {
  final UserType? userType;
  final void Function(String password, String confirmPassword) onConfirm;

  const NewPasswordBottomSheet({
    required this.onConfirm,
    super.key,
    this.userType,
  });

  static Future<void> show(
    BuildContext context, {
    required void Function(String password, String confirmPassword) onConfirm,
    UserType? userType,
  }) {
    final authBloc = context.read<AuthBloc>();
    return showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppCircular.r20),
        ),
      ),
      backgroundColor: context.colors.surfaceContainerLowest,
      builder: (modalContext) => BlocProvider.value(
        value: authBloc,
        child: NewPasswordBottomSheet(userType: userType, onConfirm: onConfirm),
      ),
    );
  }

  @override
  State<NewPasswordBottomSheet> createState() => _NewPasswordBottomSheetState();
}

class _NewPasswordBottomSheetState extends State<NewPasswordBottomSheet> {
  final _formKey = GlobalKey<FormState>();
  final _passCtrl = TextEditingController();
  final _confirmPassCtrl = TextEditingController();
  final _passFocus = FocusNode();
  final _confirmPassFocus = FocusNode();

  @override
  void dispose() {
    _passCtrl.dispose();
    _confirmPassCtrl.dispose();
    _passFocus.dispose();
    _confirmPassFocus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final iconColor = context.colors.onSurfaceVariant;

    return BlocConsumer<AuthBloc, AuthState>(
      listenWhen: (prev, curr) =>
          prev.status != curr.status ||
          prev.failure != curr.failure ||
          prev.feedback != curr.feedback,
      listener: (context, state) {
        if (state.status == AuthStatus.passwordResetSuccess) {
          Navigator.pop(context);
          CustomSnackBar.showSuccess(
            context,
            message:
                state.feedback?.toLocalizedMessage(context) ??
                S.of(context).passwordResetSuccessMessage,
          );
          unawaited(
            Go.offAllNamed(NamedRoutes.login, arguments: widget.userType),
          );
        } else if (state.status == AuthStatus.error && state.failure != null) {
          CustomSnackBar.showError(
            context,
            message: state.failure!.toLocalizedMessage(context),
          );
        }
      },
      buildWhen: (prev, curr) =>
          prev.resetPasswordLoading != curr.resetPasswordLoading,
      builder: (context, state) {
        final isResetLoading = state.resetPasswordLoading;

        return SafeArea(
          top: false,
          child: SingleChildScrollView(
            padding: EdgeInsetsDirectional.fromSTEB(
              20,
              16,
              20,
              MediaQuery.viewInsetsOf(context).bottom + 24,
            ),
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Center(child: BottomSheetDragHandle()),
                  16.szH,
                  Text(
                    s.setNewPasswordTitle,
                    style: context.textTheme.titleLarge,
                  ),
                  6.szH,
                  Text(
                    s.setNewPasswordSub,
                    style: context.textTheme.bodyMedium?.copyWith(
                      color: context.colors.onSurfaceVariant,
                    ),
                  ),
                  20.szH,

                  DefaultTextField(
                    controller: _passCtrl,
                    focusNode: _passFocus,
                    onSubmitted: (_) => _confirmPassFocus.requestFocus(),
                    label: s.passwordLabel,
                    hint: s.passwordHint,
                    isPassword: true,
                    prefixIcon: Icon(
                      Icons.lock_outline_rounded,
                      color: iconColor,
                      size: 20,
                    ),
                    validator: (val) => Validators.validatePassword(
                      val,
                      emptyMessage: s.passwordHint,
                      minLengthMessage: s.passwordValidationMessage,
                    ),
                  ),

                  16.szH,

                  DefaultTextField(
                    controller: _confirmPassCtrl,
                    focusNode: _confirmPassFocus,
                    action: TextInputAction.done,
                    onSubmitted: (_) {
                      if (!isResetLoading &&
                          (_formKey.currentState?.validate() ?? false)) {
                        widget.onConfirm(_passCtrl.text, _confirmPassCtrl.text);
                      }
                    },
                    label: s.confirmPasswordLabel,
                    hint: s.confirmPasswordHint,
                    isPassword: true,
                    prefixIcon: Icon(
                      Icons.lock_reset_rounded,
                      color: iconColor,
                      size: 20,
                    ),
                    validator: (val) => Validators.validatePasswordConfirm(
                      val,
                      _passCtrl.text,
                      emptyMessage: s.confirmPasswordHint,
                      mismatchMessage: s.confirmPasswordMismatch,
                    ),
                  ),

                  24.szH,

                  CustomButton(
                    text: s.confirmAndSavePassword,
                    isLoading: isResetLoading,
                    onPressed: isResetLoading
                        ? null
                        : () {
                            if (_formKey.currentState?.validate() ?? false) {
                              widget.onConfirm(
                                _passCtrl.text,
                                _confirmPassCtrl.text,
                              );
                            }
                          },
                    backgroundColor: context.colors.primary,
                    textStyle: context.textTheme.titleMedium?.copyWith(
                      color: context.colors.onPrimary,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
