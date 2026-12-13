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
import 'package:m_kemet/src/core/responsive/responsive.dart';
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
import 'package:m_kemet/src/features/auth/presentation/bloc/otp_cooldown_tracker.dart';
import 'package:m_kemet/src/features/auth/presentation/bloc/otp_failure_classifier.dart';
import 'package:m_kemet/src/features/auth/presentation/view/login_screen.dart';
import 'package:m_kemet/src/features/auth/presentation/widgets/auth_widgets.dart';
import 'package:m_kemet/src/features/user_type_selection/domain/entities/user_type.dart';
import 'package:material_ui/material_ui.dart';

enum OtpFlowType { registration, unverifiedLogin, passwordReset }

class OtpScreenArgs {
  final String email;
  final UserType? userType;
  final OtpFlowType flowType;
  final bool autoResend;

  const OtpScreenArgs({
    required this.email,
    this.userType,
    this.flowType = OtpFlowType.registration,
    this.autoResend = false,
  });

  bool get isPasswordReset => flowType == OtpFlowType.passwordReset;
}

class OtpVerificationScreen extends StatelessWidget {
  final OtpScreenArgs? args;
  final UserType? userType;

  const OtpVerificationScreen({super.key, this.args, this.userType});

  @override
  Widget build(BuildContext context) {
    final email = (args?.email ?? '').trim().toLowerCase();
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

class _OtpVerificationViewState extends State<_OtpVerificationView>
    with WidgetsBindingObserver {
  final _pinController = TextEditingController();
  final _pinFocusNode = FocusNode();
  Timer? _timer;
  DateTime? _resendAvailableAt;
  int _secondsRemaining = OtpCooldownTracker.defaultCooldownSeconds;
  bool _isCheckingProfile = false;

  String get _email => (widget.args?.email ?? '').trim().toLowerCase();
  OtpFlowType get _flowType =>
      widget.args?.flowType ?? OtpFlowType.registration;
  bool get _isPasswordReset => _flowType == OtpFlowType.passwordReset;
  bool get _shouldAutoResend =>
      (widget.args?.autoResend ?? false) && !_isPasswordReset;
  String get _cooldownBucket => _isPasswordReset
      ? OtpCooldownTracker.passwordResetBucket
      : OtpCooldownTracker.registerBucket;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);

    final trackedRemaining = OtpCooldownTracker.remainingSeconds(
      _email,
      bucket: _cooldownBucket,
    );

    if (_shouldAutoResend && _email.isNotEmpty) {
      if (trackedRemaining > 0) {
        _startTimer(trackedRemaining);
      } else {
        _secondsRemaining = 0;
      }
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        unawaited(
          context.read<AuthBloc>().resendOtp(_email, isAutoResend: true),
        );
      });
    } else {
      _startTimer(
        trackedRemaining > 0
            ? trackedRemaining
            : OtpCooldownTracker.defaultCooldownSeconds,
      );
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      _syncTimerFromClock();
    }
  }

  void _startTimer(int seconds) {
    _timer?.cancel();
    if (seconds <= 0) {
      _resendAvailableAt = null;
      if (mounted) {
        setState(() => _secondsRemaining = 0);
      } else {
        _secondsRemaining = 0;
      }
      return;
    }

    _resendAvailableAt = DateTime.now().add(Duration(seconds: seconds));
    if (mounted) {
      setState(() => _secondsRemaining = seconds);
    } else {
      _secondsRemaining = seconds;
    }

    _timer = Timer.periodic(
      const Duration(seconds: 1),
      (_) => _syncTimerFromClock(),
    );
  }

  void _syncTimerFromClock() {
    final target = _resendAvailableAt;
    if (target == null) return;
    final remaining = target.difference(DateTime.now()).inSeconds;
    if (remaining <= 0) {
      _stopTimer();
    } else if (mounted && remaining != _secondsRemaining) {
      setState(() => _secondsRemaining = remaining);
    }
  }

  void _stopTimer() {
    _timer?.cancel();
    _timer = null;
    _resendAvailableAt = null;
    if (mounted && _secondsRemaining != 0) {
      setState(() => _secondsRemaining = 0);
    } else {
      _secondsRemaining = 0;
    }
  }

  void _clearAndRefocusPin() {
    _pinController.clear();
    if (mounted) {
      _pinFocusNode.requestFocus();
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _timer?.cancel();
    _pinController.dispose();
    _pinFocusNode.dispose();
    super.dispose();
  }

  void _onVerifyPressed() {
    final bloc = context.read<AuthBloc>();
    if (bloc.state.isLoading || _isCheckingProfile) return;

    final code = OtpFailureClassifier.normalizeOtpCode(_pinController.text);
    if (code.length != 6) {
      CustomSnackBar.showError(context, message: S.of(context).otpIncomplete);
      return;
    }

    if (_isPasswordReset) {
      unawaited(bloc.verifyResetOtp(email: _email, code: code));
    } else {
      unawaited(
        bloc.verifyOtp(email: _email, code: code, userType: widget.userType),
      );
    }
  }

  void _onResendPressed() {
    final bloc = context.read<AuthBloc>();
    if (bloc.state.resendOtpLoading || _email.isEmpty) return;

    if (_isPasswordReset) {
      unawaited(bloc.resendResetOtp(_email));
    } else {
      unawaited(bloc.resendOtp(_email));
    }
  }

  void _showNewPasswordSheet() {
    final normalizedCode = OtpFailureClassifier.normalizeOtpCode(
      _pinController.text,
    );
    unawaited(
      NewPasswordBottomSheet.show(
        context,
        userType: widget.userType,
        onConfirm: (password, confirmPassword) {
          unawaited(
            context.read<AuthBloc>().resetPassword(
              ResetPasswordParams(
                email: _email,
                code: normalizedCode,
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
          if (_pinController.text.isNotEmpty) {
            _clearAndRefocusPin();
          }
          if (state.otpCooldownSeconds == 0) {
            _stopTimer();
          }
        } else if (state.status == AuthStatus.otpExpired) {
          CustomSnackBar.showError(
            context,
            message: state.errorMessage ?? S.of(context).otpIncomplete,
          );
          _clearAndRefocusPin();
          _stopTimer();
        } else if (state.status == AuthStatus.otpAlreadyVerified) {
          CustomSnackBar.showSuccess(
            context,
            message:
                state.successMessage ??
                S.of(context).accountAlreadyVerifiedMessage,
          );
          unawaited(
            Go.offAllNamed(
              NamedRoutes.login,
              arguments: LoginScreenArgs(
                userType: widget.userType,
                initialEmail: _email,
              ),
            ),
          );
        } else if (state.status == AuthStatus.otpCooldownActive) {
          final remaining =
              state.otpCooldownSeconds ??
              OtpCooldownTracker.defaultCooldownSeconds;
          _startTimer(remaining);
          CustomSnackBar.showInfo(
            context,
            message: state.successMessage ?? S.of(context).otpAlreadySentHint,
          );
        } else if (state.status == AuthStatus.otpResent) {
          CustomSnackBar.showSuccess(
            context,
            message: state.successMessage ?? S.of(context).otpResentSuccess,
          );
          _pinController.clear();
          _startTimer(
            state.otpCooldownSeconds ??
                OtpCooldownTracker.defaultCooldownSeconds,
          );
        } else if (state.status == AuthStatus.otpVerified) {
          CustomSnackBar.showSuccess(
            context,
            message:
                state.successMessage ?? S.of(context).otpVerifiedSuccessMessage,
          );
          final targetType = state.userType ?? widget.userType;
          if (targetType == UserType.jobSeeker) {
            if (_flowType == OtpFlowType.registration) {
              // Fresh registration — go straight to profile setup form
              unawaited(SessionManager.setJobSeekerProfileCompleted(false));
              unawaited(Go.offAllNamed(NamedRoutes.jobSeekerProfileSetup));
            } else {
              // Unverified login — resolve destination from backend profile state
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
          maxContentWidth: Responsive.formMaxWidth,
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

                8.szH,

                Text(
                  S.of(context).otpSpamHint,
                  style: getTextStyle().greyColor.w400.s13.copyWith(
                    height: 1.4,
                  ),
                ),

                28.szH,

                // Custom 6-Digit PIN Box Input
                CustomPinInput(
                  controller: _pinController,
                  focusNode: _pinFocusNode,
                  readOnly: isLoading || _isCheckingProfile,
                  onCompleted: (_) => _onVerifyPressed(),
                ),

                24.szH,

                // Resend Timer Row
                OtpTimerResendSection(
                  isLoading: state.resendOtpLoading,
                  secondsRemaining: _secondsRemaining,
                  onResend: _onResendPressed,
                ),

                32.szH,

                // Verify Button
                CustomButton(
                  text: S.of(context).verifyAction,
                  isLoading: isLoading || _isCheckingProfile,
                  onPressed: (isLoading || _isCheckingProfile)
                      ? null
                      : _onVerifyPressed,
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
