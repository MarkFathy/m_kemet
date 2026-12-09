import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:m_kemet/src/config/res/app_sizes.dart';
import 'package:m_kemet/src/config/res/color_manager.dart';
import 'package:m_kemet/src/config/res/font_manager.dart';
import 'package:m_kemet/src/config/res/text_style_extensions.dart';
import 'package:m_kemet/src/core/extensions/sized_box_helper.dart';
import 'package:m_kemet/src/core/navigation/named_routes.dart';
import 'package:m_kemet/src/core/navigation/navigator.dart';
import 'package:m_kemet/src/core/services/service_locator/service_locator.dart';
import 'package:m_kemet/src/core/services/session_manager.dart';
import 'package:m_kemet/src/core/widgets/app_scaffold.dart';
import 'package:m_kemet/src/core/widgets/buttons/custom_back_button.dart';
import 'package:m_kemet/src/core/widgets/buttons/custom_button.dart';
import 'package:m_kemet/src/core/widgets/custom_snack_bar.dart';
import 'package:m_kemet/src/core/widgets/text_fields/custom_pin_input.dart';
import 'package:m_kemet/src/features/auth/domain/usecases/reset_password_usecase.dart';
import 'package:m_kemet/src/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:m_kemet/src/features/auth/presentation/bloc/auth_state.dart';
import 'package:m_kemet/src/features/auth/presentation/widgets/auth_widgets.dart';
import 'package:m_kemet/src/features/user_type_selection/domain/entities/user_type.dart';
import 'package:material_ui/material_ui.dart';

class OtpScreenArgs {
  final String email;
  final UserType? userType;
  final bool isPasswordReset;

  const OtpScreenArgs({
    required this.email,
    this.userType,
    this.isPasswordReset = false,
  });
}

class OtpVerificationScreen extends StatelessWidget {
  final OtpScreenArgs? args;
  final UserType? userType;

  const OtpVerificationScreen({super.key, this.args, this.userType});

  @override
  Widget build(BuildContext context) {
    final email = args?.email ?? '';
    final resolvedUserType = args?.userType ?? userType ?? UserType.jobSeeker;

    return BlocProvider<AuthBloc>(
      create: (context) => sl<AuthBloc>()
        ..setUserType(resolvedUserType)
        ..setPendingEmail(email),
      child: _OtpVerificationView(args: args, userType: resolvedUserType),
    );
  }
}

class _OtpVerificationView extends StatefulWidget {
  final OtpScreenArgs? args;
  final UserType userType;

  const _OtpVerificationView({required this.userType, this.args});

  @override
  State<_OtpVerificationView> createState() => _OtpVerificationViewState();
}

class _OtpVerificationViewState extends State<_OtpVerificationView> {
  final _pinController = TextEditingController();
  late Timer _timer;
  int _secondsRemaining = 120;
  bool _isCheckingProfile = false;

  String get _email => widget.args?.email ?? '';
  bool get _isPasswordReset => widget.args?.isPasswordReset ?? false;

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  void _startTimer() {
    _secondsRemaining = 120;
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_secondsRemaining > 0) {
        setState(() => _secondsRemaining--);
      } else {
        _timer.cancel();
      }
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    _pinController.dispose();
    super.dispose();
  }

  void _onVerifyPressed() {
    final code = _pinController.text.trim();
    if (code.length != 6) {
      CustomSnackBar.showError(context, message: S.of(context).otpIncomplete);
      return;
    }

    final cubit = context.read<AuthBloc>();
    if (_isPasswordReset) {
      unawaited(cubit.verifyResetOtp(email: _email, code: code));
    } else {
      unawaited(
        cubit.verifyOtp(email: _email, code: code, userType: widget.userType),
      );
    }
  }

  void _showNewPasswordSheet() {
    unawaited(
      NewPasswordBottomSheet.show(
        context,
        userType: widget.userType,
        onConfirm: (password, confirmPassword) {
          unawaited(
            context.read<AuthBloc>().resetPassword(
              ResetPasswordParams(
                email: _email,
                code: _pinController.text.trim(),
                password: password,
                passwordConfirmation: confirmPassword,
              ),
            ),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isEmployer = widget.userType == UserType.employer;

    return BlocConsumer<AuthBloc, AuthState>(
      listener: (context, state) {
        if (state.status == AuthStatus.error && state.errorMessage != null) {
          CustomSnackBar.showError(context, message: state.errorMessage!);
        } else if (state.status == AuthStatus.otpResent) {
          CustomSnackBar.showSuccess(
            context,
            message: state.successMessage ?? S.of(context).otpResentSuccess,
          );
          _startTimer();
        } else if (state.status == AuthStatus.otpVerified) {
          CustomSnackBar.showSuccess(
            context,
            message:
                state.successMessage ?? S.of(context).otpVerifiedSuccessMessage,
          );
          final targetType = state.userType ?? widget.userType;
          if (targetType == UserType.jobSeeker) {
            if (_isPasswordReset) {
              // Login OTP — check profile status to decide destination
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
              // Registration OTP — always go to profile setup form (fresh registration)
              unawaited(SessionManager.setJobSeekerProfileCompleted(false));
              unawaited(Go.offAllNamed(NamedRoutes.jobSeekerProfileSetup));
            }
          } else {
            unawaited(Go.offAllNamed(NamedRoutes.companyMain));
          }
        } else if (state.status == AuthStatus.resetOtpVerified) {
          CustomSnackBar.showSuccess(
            context,
            message:
                state.successMessage ?? S.of(context).otpVerifiedSuccessMessage,
          );
          _showNewPasswordSheet();
        }
      },
      builder: (context, state) {
        final isLoading = state.isLoading;

        return AppScaffold(
          safeTop: true,
          backgroundColor: AppColors.pageBg,
          body: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.symmetric(vertical: AppPadding.pH12),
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

                20.szH,

                // Title & Subtitle
                Text(
                  S.of(context).otpTitle,
                  style: getTextStyle().darkNavy.w700.s20,
                ),

                6.szH,

                Text(
                  S.of(context).otpSubtitle,
                  style: getTextStyle().greyColor.w400.s16.copyWith(
                    height: 1.5,
                  ),
                ),

                if (_email.isNotEmpty) ...[
                  4.szH,
                  Text(_email, style: getTextStyle().darkNavy.w600.s15),
                ],

                28.szH,

                // Custom 6-Digit PIN Box Input
                CustomPinInput(
                  controller: _pinController,
                  onCompleted: (pin) => _onVerifyPressed(),
                ),

                24.szH,

                // Resend Timer Row
                OtpTimerResendSection(
                  isLoading: state.resendOtpLoading,
                  secondsRemaining: _secondsRemaining,
                  onResend: () {
                    unawaited(context.read<AuthBloc>().resendOtp(_email));
                  },
                ),

                32.szH,

                // Verify Button
                CustomButton(
                  text: S.of(context).verifyAction,
                  isLoading: isLoading || _isCheckingProfile,
                  onPressed: _isCheckingProfile ? null : _onVerifyPressed,
                ),

                16.szH,
              ],
            ),
          ),
        );
      },
    );
  }
}
