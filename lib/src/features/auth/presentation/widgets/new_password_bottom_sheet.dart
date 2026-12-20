import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:m_kemet/src/core/extensions/context_extension.dart';
import 'package:m_kemet/src/core/extensions/sized_box_helper.dart';
import 'package:m_kemet/src/core/navigation/named_routes.dart';
import 'package:m_kemet/src/core/navigation/navigator.dart';
import 'package:m_kemet/src/core/theme/color_manager.dart';
import 'package:m_kemet/src/core/utils/validators.dart';
import 'package:m_kemet/src/core/widgets/buttons/custom_button.dart';
import 'package:m_kemet/src/core/widgets/feedback/custom_snack_bar.dart';
import 'package:m_kemet/src/core/widgets/inputs/default_text_field.dart';
import 'package:m_kemet/src/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:m_kemet/src/features/auth/presentation/bloc/auth_state.dart';
import 'package:m_kemet/src/features/user_type_selection/domain/entities/user_type.dart';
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
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      backgroundColor: Colors.white,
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
  Widget build(BuildContext context) => BlocConsumer<AuthBloc, AuthState>(
    listener: (context, state) {
      if (state.status == AuthStatus.passwordResetSuccess) {
        Navigator.pop(context);
        CustomSnackBar.showSuccess(
          context,
          message:
              state.successMessage ?? S.of(context).passwordResetSuccessMessage,
        );
        unawaited(
          Go.offAllNamed(NamedRoutes.login, arguments: widget.userType),
        );
      } else if (state.status == AuthStatus.error &&
          state.errorMessage != null) {
        CustomSnackBar.showError(context, message: state.errorMessage!);
      }
    },
    builder: (context, state) {
      final isResetLoading = state.resetPasswordLoading;

      return SafeArea(
        top: false,
        child: SingleChildScrollView(
          padding: EdgeInsets.only(
            left: 20,
            right: 20,
            top: 16,
            bottom: MediaQuery.viewInsetsOf(context).bottom + 24,
          ),
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(
                      color: AppColors.switchActiveTrack,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
                16.szH,
                Text(
                  S.of(context).setNewPasswordTitle,
                  style: context.textTheme.titleLarge,
                ),
                6.szH,
                Text(
                  S.of(context).setNewPasswordSub,
                  style: context.textTheme.bodyMedium?.copyWith(color: context.colors.onSurfaceVariant),
                ),
                20.szH,

                DefaultTextField(
                  controller: _passCtrl,
                  focusNode: _passFocus,
                  onSubmitted: (_) => _confirmPassFocus.requestFocus(),
                  label: S.of(context).passwordLabel,
                  hint: S.of(context).passwordHint,
                  isPassword: true,
                  prefixIcon: const Icon(
                    Icons.lock_outline_rounded,
                    color: AppColors.greyColor,
                    size: 20,
                  ),
                  validator: (val) => Validators.validatePassword(
                    val,
                    emptyMessage: S.of(context).passwordHint,
                    minLengthMessage: S.of(context).passwordValidationMessage,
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
                  label: S.of(context).confirmPasswordLabel,
                  hint: S.of(context).confirmPasswordHint,
                  isPassword: true,
                  prefixIcon: const Icon(
                    Icons.lock_reset_rounded,
                    color: AppColors.greyColor,
                    size: 20,
                  ),
                  validator: (val) => Validators.validatePasswordConfirm(
                    val,
                    _passCtrl.text,
                    emptyMessage: S.of(context).confirmPasswordHint,
                    mismatchMessage: S.of(context).confirmPasswordMismatch,
                  ),
                ),

                24.szH,

                CustomButton(
                  text: S.of(context).confirmAndSavePassword,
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
                  textStyle: context.textTheme.titleMedium?.copyWith(color: context.colors.onPrimary, fontWeight: FontWeight.w700),
                ),
              ],
            ),
          ),
        ),
      );
    },
  );
}
