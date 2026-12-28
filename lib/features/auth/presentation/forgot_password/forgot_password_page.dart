import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:m_kemet/core/di/service_locator.dart';
import 'package:m_kemet/core/extensions/context_extension.dart';
import 'package:m_kemet/core/extensions/sized_box_helper.dart';
import 'package:m_kemet/core/navigation/named_routes.dart';
import 'package:m_kemet/core/navigation/navigator.dart';
import 'package:m_kemet/core/theme/app_sizes.dart';
import 'package:m_kemet/core/theme/responsive.dart';
import 'package:m_kemet/core/utils/validators.dart';
import 'package:m_kemet/core/widgets/buttons/custom_back_button.dart';
import 'package:m_kemet/core/widgets/buttons/custom_button.dart';
import 'package:m_kemet/core/widgets/feedback/custom_snack_bar.dart';
import 'package:m_kemet/core/widgets/inputs/default_text_field.dart';
import 'package:m_kemet/features/auth/presentation/otp_verification/otp_verification_page.dart';
import 'package:m_kemet/features/auth/presentation/shared/auth_l10n_mapper.dart';
import 'package:m_kemet/features/auth/presentation/shared/bloc/auth_bloc.dart';
import 'package:m_kemet/features/auth/presentation/shared/bloc/auth_state.dart';
import 'package:m_kemet/features/auth/presentation/shared/widgets/auth_header.dart';
import 'package:m_kemet/features/auth/presentation/shared/widgets/auth_role_badge.dart';
import 'package:m_kemet/features/user_type_selection/domain/entities/user_type/user_type.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:material_ui/material_ui.dart';

class ForgotPasswordPage extends StatelessWidget {
  final UserType? userType;

  const ForgotPasswordPage({super.key, this.userType});

  @override
  Widget build(BuildContext context) {
    final selectedType = userType ?? UserType.jobSeeker;

    return BlocProvider<AuthBloc>(
      create: (context) => sl<AuthBloc>()..setUserType(selectedType),
      child: _ForgotPasswordView(userType: selectedType),
    );
  }
}

class _ForgotPasswordView extends StatefulWidget {
  final UserType userType;

  const _ForgotPasswordView({required this.userType});

  @override
  State<_ForgotPasswordView> createState() => _ForgotPasswordViewState();
}

class _ForgotPasswordViewState extends State<_ForgotPasswordView> {
  final _formKey = GlobalKey<FormState>();
  final _accountController = TextEditingController();

  @override
  void dispose() {
    _accountController.dispose();
    super.dispose();
  }

  void _onSendResetCodePressed() {
    if (_formKey.currentState?.validate() ?? false) {
      unawaited(
        context.read<AuthBloc>().forgotPassword(_accountController.text.trim()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final isEmployer = widget.userType == UserType.employer;
    final s = S.of(context);
    final horizontalPadding = Responsive.contentHorizontalPadding(
      MediaQuery.sizeOf(context).width,
      maxWidth: Responsive.formMaxWidth,
    );

    return BlocConsumer<AuthBloc, AuthState>(
      listenWhen: (prev, curr) =>
          prev.status != curr.status ||
          prev.failure != curr.failure ||
          prev.feedback != curr.feedback,
      listener: (context, state) {
        if (state.status == AuthStatus.error && state.failure != null) {
          CustomSnackBar.showError(
            context,
            message: state.failure!.toLocalizedMessage(context),
          );
        } else if (state.status == AuthStatus.otpSent) {
          CustomSnackBar.showSuccess(
            context,
            message:
                state.feedback?.toLocalizedMessage(context) ??
                S.of(context).otpSentSuccess,
          );
          unawaited(
            Go.toNamed(
              NamedRoutes.otpVerification,
              arguments: OtpScreenArgs(
                email: _accountController.text.trim(),
                userType: widget.userType,
                flowType: OtpFlowType.passwordReset,
              ),
            ),
          );
        }
      },
      buildWhen: (prev, curr) => prev.status != curr.status,
      builder: (context, state) {
        final isLoading = state.isLoading;

        return Scaffold(
          backgroundColor: context.colors.surface,
          body: SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
              child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppPadding.pW20,
                    vertical: AppPadding.pH16,
                  ),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const CustomBackButton(),
                            AuthRoleBadge(isEmployer: isEmployer),
                          ],
                        ),

                        32.szH,

                        AuthHeader(
                          title: s.forgotPasswordTitle,
                          subtitle: s.forgotPasswordSub,
                        ),

                        36.szH,

                        DefaultTextField(
                          controller: _accountController,
                          label: s.emailLabel,
                          hint: s.emailHint,
                          inputType: TextInputType.emailAddress,
                          action: TextInputAction.done,
                          onSubmitted: (_) => _onSendResetCodePressed(),
                          prefixIcon: Icon(
                            Icons.email_outlined,
                            color: context.colors.onSurfaceVariant,
                            size: 20,
                          ),
                          validator: (value) => Validators.validateEmail(
                            value,
                            emptyMessage: s.emailHint,
                            invalidMessage: s.emailValidationMessage,
                          ),
                        ),

                        28.szH,

                        CustomButton(
                          text: s.sendResetCode,
                          isLoading: isLoading,
                          onPressed: _onSendResetCodePressed,
                          backgroundColor: context.colors.primary,
                          textStyle: context.textTheme.titleMedium?.copyWith(
                            color: context.colors.onPrimary,
                            fontWeight: FontWeight.w700,
                          ),
                        ),

                        32.szH,

                        Center(
                          child: TextButton.icon(
                            onPressed: Go.back,
                            icon: Icon(
                              Icons.arrow_back_rounded,
                              color: context.colors.primary,
                              size: 18,
                            ),
                            label: Text(
                              s.signInNow,
                              style: context.textTheme.titleSmall,
                            ),
                          ),
                        ),

                        16.szH,
                      ],
                    ),
                  ),
              ),
            ),
          ),
        );
      },
    );
  }
}
