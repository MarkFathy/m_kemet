import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:m_kemet/core/di/service_locator.dart';
import 'package:m_kemet/core/extensions/context_extension.dart';
import 'package:m_kemet/core/extensions/sized_box_helper.dart';
import 'package:m_kemet/core/navigation/named_routes.dart';
import 'package:m_kemet/core/navigation/navigator.dart';
import 'package:m_kemet/core/services/session_manager.dart';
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
import 'package:m_kemet/features/auth/presentation/shared/widgets/auth_switch_prompt.dart';
import 'package:m_kemet/features/user_type_selection/domain/entities/user_type/user_type.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:material_ui/material_ui.dart';

class LoginScreenArgs {
  final UserType? userType;
  final String? initialEmail;

  const LoginScreenArgs({this.userType, this.initialEmail});
}

class LoginPage extends StatelessWidget {
  final UserType? userType;
  final String? initialEmail;

  const LoginPage({super.key, this.userType, this.initialEmail});

  @override
  Widget build(BuildContext context) {
    final selectedType = userType ?? UserType.jobSeeker;

    return BlocProvider<AuthBloc>(
      create: (context) => sl<AuthBloc>()..setUserType(selectedType),
      child: _LoginView(userType: selectedType, initialEmail: initialEmail),
    );
  }
}

class _LoginView extends StatefulWidget {
  final UserType userType;
  final String? initialEmail;

  const _LoginView({required this.userType, this.initialEmail});

  @override
  State<_LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<_LoginView> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _emailController;
  final _passwordController = TextEditingController();
  final _emailFocus = FocusNode();
  final _passwordFocus = FocusNode();
  bool _isCheckingProfile = false;

  @override
  void initState() {
    super.initState();
    _emailController = TextEditingController(text: widget.initialEmail ?? '');
  }

  @override
  void dispose() {
    _emailFocus.dispose();
    _passwordFocus.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _onLoginPressed() {
    if (_isCheckingProfile) return;
    if (_formKey.currentState?.validate() ?? false) {
      unawaited(
        context.read<AuthBloc>().login(
          email: _emailController.text.trim(),
          password: _passwordController.text,
          fallbackUserType: widget.userType,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final isEmployer = widget.userType == UserType.employer;
    final s = S.of(context);
    final iconColor = context.colors.onSurfaceVariant;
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
        } else if (state.status == AuthStatus.otpRequired) {
          final email = state.pendingEmail ?? _emailController.text.trim();
          CustomSnackBar.showInfo(
            context,
            message:
                state.feedback?.toLocalizedMessage(context) ??
                S.of(context).accountNotVerifiedOtpMessage,
          );
          unawaited(
            Go.toNamed(
              NamedRoutes.otpVerification,
              arguments: OtpScreenArgs(
                email: email,
                userType: state.userType ?? widget.userType,
                flowType: OtpFlowType.unverifiedLogin,
                autoResend: state.shouldAutoResendOtp,
              ),
            ),
          );
        } else if (state.status == AuthStatus.loginSuccess ||
            state.status == AuthStatus.authenticated) {
          CustomSnackBar.showSuccess(
            context,
            message:
                state.feedback?.toLocalizedMessage(context) ??
                S.of(context).loginSuccessMessage,
          );
          final targetType = state.userType ?? widget.userType;
          if (targetType == UserType.jobSeeker) {
            setState(() => _isCheckingProfile = true);
            unawaited(
              SessionManager.getJobSeekerRouteDestination().then((dest) {
                if (mounted) {
                  setState(() => _isCheckingProfile = false);
                  unawaited(
                    Go.offAllNamed(dest.route, arguments: dest.tabIndex),
                  );
                }
              }),
            );
          } else {
            unawaited(Go.offAllNamed(NamedRoutes.companyMain));
          }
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
                  padding: const EdgeInsets.symmetric(vertical: AppPadding.pH16),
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
                          title: s.loginTitle,
                          subtitle: s.loginSubtitle,
                        ),

                        36.szH,

                        DefaultTextField(
                          controller: _emailController,
                          focusNode: _emailFocus,
                          onSubmitted: (_) => _passwordFocus.requestFocus(),
                          label: s.emailLabel,
                          hint: s.emailHint,
                          inputType: TextInputType.emailAddress,
                          prefixIcon: Icon(
                            Icons.email_outlined,
                            color: iconColor,
                            size: 20,
                          ),
                          validator: (value) => Validators.validateEmail(
                            value,
                            emptyMessage: s.emailHint,
                            invalidMessage: s.emailValidationMessage,
                          ),
                        ),

                        20.szH,

                        DefaultTextField(
                          controller: _passwordController,
                          focusNode: _passwordFocus,
                          label: s.passwordLabel,
                          hint: s.passwordHint,
                          isPassword: true,
                          action: TextInputAction.done,
                          onSubmitted: (_) {
                            if (!_isCheckingProfile) _onLoginPressed();
                          },
                          prefixIcon: Icon(
                            Icons.lock_outline_rounded,
                            color: iconColor,
                            size: 20,
                          ),
                          validator: (value) => Validators.validatePassword(
                            value,
                            emptyMessage: s.passwordHint,
                            minLengthMessage: s.passwordValidationMessage,
                          ),
                        ),

                        12.szH,

                        Align(
                          alignment: AlignmentDirectional.centerEnd,
                          child: TextButton(
                            onPressed: () => unawaited(
                              Go.toNamed(
                                NamedRoutes.forgotPassword,
                                arguments: widget.userType,
                              ),
                            ),
                            child: Text(
                              s.forgotPassword,
                              style: context.textTheme.titleSmall,
                            ),
                          ),
                        ),

                        24.szH,

                        CustomButton(
                          text: s.loginAction,
                          isLoading: isLoading || _isCheckingProfile,
                          onPressed: _isCheckingProfile ? null : _onLoginPressed,
                        ),

                        32.szH,

                        AuthSwitchPrompt(
                          promptText: s.dontHaveAccount,
                          actionText: s.signUpNow,
                          onAction: () => unawaited(
                            Go.offNamed(
                              NamedRoutes.register,
                              arguments: widget.userType,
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
