import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:m_kemet/src/core/di/service_locator.dart';
import 'package:m_kemet/src/core/extensions/context_extension.dart';
import 'package:m_kemet/src/core/extensions/sized_box_helper.dart';
import 'package:m_kemet/src/core/navigation/named_routes.dart';
import 'package:m_kemet/src/core/navigation/navigator.dart';
import 'package:m_kemet/src/core/responsive/responsive.dart';
import 'package:m_kemet/src/core/services/session_manager.dart';
import 'package:m_kemet/src/core/theme/app_sizes.dart';
import 'package:m_kemet/src/core/theme/color_manager.dart';
import 'package:m_kemet/src/core/utils/validators.dart';
import 'package:m_kemet/src/core/widgets/buttons/custom_back_button.dart';
import 'package:m_kemet/src/core/widgets/buttons/custom_button.dart';
import 'package:m_kemet/src/core/widgets/feedback/custom_snack_bar.dart';
import 'package:m_kemet/src/core/widgets/inputs/default_text_field.dart';
import 'package:m_kemet/src/core/widgets/layout/app_scaffold.dart';
import 'package:m_kemet/src/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:m_kemet/src/features/auth/presentation/bloc/auth_state.dart';
import 'package:m_kemet/src/features/auth/presentation/view/otp_verification_screen.dart';
import 'package:m_kemet/src/features/auth/presentation/widgets/auth_widgets.dart';
import 'package:m_kemet/src/features/user_type_selection/domain/entities/user_type.dart';
import 'package:material_ui/material_ui.dart';

class LoginScreenArgs {
  final UserType? userType;
  final String? initialEmail;

  const LoginScreenArgs({this.userType, this.initialEmail});
}

class LoginScreen extends StatelessWidget {
  final UserType? userType;
  final String? initialEmail;

  const LoginScreen({super.key, this.userType, this.initialEmail});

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

    return BlocConsumer<AuthBloc, AuthState>(
      listener: (context, state) {
        if (state.status == AuthStatus.error && state.errorMessage != null) {
          CustomSnackBar.showError(context, message: state.errorMessage!);
        } else if (state.status == AuthStatus.otpRequired) {
          final email = state.pendingEmail ?? _emailController.text.trim();
          CustomSnackBar.showInfo(
            context,
            message:
                state.successMessage ??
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
            message: state.successMessage ?? S.of(context).loginSuccessMessage,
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
      builder: (context, state) {
        final isLoading = state.isLoading;

        return AppScaffold(
          safeTop: true,
          maxContentWidth: Responsive.formMaxWidth,
          backgroundColor: context.colors.surface,
          body: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.symmetric(vertical: AppPadding.pH16),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Top Bar
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const CustomBackButton(),
                      AuthRoleBadge(isEmployer: isEmployer),
                    ],
                  ),

                  32.szH,

                  // Header
                  AuthHeader(
                    title: S.of(context).loginTitle,
                    subtitle: S.of(context).loginSubtitle,
                  ),

                  36.szH,

                  // Email Input (Primary login identifier)
                  DefaultTextField(
                    controller: _emailController,
                    focusNode: _emailFocus,
                    onSubmitted: (_) => _passwordFocus.requestFocus(),
                    label: S.of(context).emailLabel,
                    hint: S.of(context).emailHint,
                    inputType: TextInputType.emailAddress,
                    prefixIcon: const Icon(
                      Icons.email_outlined,
                      color: AppColors.greyColor,
                      size: 20,
                    ),
                    validator: (value) => Validators.validateEmail(
                      value,
                      emptyMessage: S.of(context).emailHint,
                      invalidMessage: S.of(context).emailValidationMessage,
                    ),
                  ),

                  20.szH,

                  // Password Input
                  DefaultTextField(
                    controller: _passwordController,
                    focusNode: _passwordFocus,
                    label: S.of(context).passwordLabel,
                    hint: S.of(context).passwordHint,
                    isPassword: true,
                    action: TextInputAction.done,
                    onSubmitted: (_) {
                      if (!_isCheckingProfile) _onLoginPressed();
                    },
                    prefixIcon: const Icon(
                      Icons.lock_outline_rounded,
                      color: AppColors.greyColor,
                      size: 20,
                    ),
                    validator: (value) => Validators.validatePassword(
                      value,
                      emptyMessage: S.of(context).passwordHint,
                      minLengthMessage: S.of(context).passwordValidationMessage,
                    ),
                  ),

                  12.szH,

                  // Forgot Password Link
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
                        S.of(context).forgotPassword,
                        style: context.textTheme.titleSmall,
                      ),
                    ),
                  ),

                  24.szH,

                  // Login Action Button
                  CustomButton(
                    text: S.of(context).loginAction,
                    isLoading: isLoading || _isCheckingProfile,
                    onPressed: _isCheckingProfile ? null : _onLoginPressed,
                  ),

                  32.szH,

                  // Register Toggle Prompt
                  AuthSwitchPrompt(
                    promptText: S.of(context).dontHaveAccount,
                    actionText: S.of(context).signUpNow,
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
        );
      },
    );
  }
}
