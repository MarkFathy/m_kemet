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
import 'package:m_kemet/core/widgets/buttons/custom_back_button.dart';
import 'package:m_kemet/core/widgets/buttons/custom_button.dart';
import 'package:m_kemet/core/widgets/feedback/custom_snack_bar.dart';
import 'package:m_kemet/core/widgets/inputs/custom_pin_input.dart';
import 'package:m_kemet/features/auth/domain/usecases/password_reset/reset_password_usecase.dart';
import 'package:m_kemet/features/auth/presentation/login/login_page.dart';
import 'package:m_kemet/features/auth/presentation/otp_verification/widgets/otp_timer_resend_section.dart';
import 'package:m_kemet/features/auth/presentation/shared/auth_l10n_mapper.dart';
import 'package:m_kemet/features/auth/presentation/shared/bloc/auth_bloc.dart';
import 'package:m_kemet/features/auth/presentation/shared/bloc/auth_state.dart';
import 'package:m_kemet/features/auth/presentation/shared/bloc/otp_cooldown_tracker.dart';
import 'package:m_kemet/features/auth/presentation/shared/bloc/otp_failure_classifier.dart';
import 'package:m_kemet/features/auth/presentation/shared/widgets/auth_role_badge.dart';
import 'package:m_kemet/features/auth/presentation/shared/widgets/new_password_bottom_sheet.dart';
import 'package:m_kemet/features/user_type_selection/domain/entities/user_type/user_type.dart';
import 'package:m_kemet/generated/l10n.dart';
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

class OtpVerificationPage extends StatelessWidget {
  final OtpScreenArgs? args;
  final UserType? userType;

  const OtpVerificationPage({super.key, this.args, this.userType});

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
    final s = S.of(context);
    final horizontalPadding = Responsive.contentHorizontalPadding(
      MediaQuery.sizeOf(context).width,
      maxWidth: Responsive.formMaxWidth,
    );

    return BlocConsumer<AuthBloc, AuthState>(
      listenWhen: (prev, curr) =>
          prev.status != curr.status ||
          prev.failure != curr.failure ||
          prev.feedback != curr.feedback ||
          prev.otpCooldownSeconds != curr.otpCooldownSeconds,
      listener: (context, state) {
        if (state.status == AuthStatus.error && state.failure != null) {
          CustomSnackBar.showError(
            context,
            message: state.failure!.toLocalizedMessage(context),
          );
          if (_pinController.text.isNotEmpty) {
            _clearAndRefocusPin();
          }
          if (state.otpCooldownSeconds == 0) {
            _stopTimer();
          }
        } else if (state.status == AuthStatus.otpExpired) {
          CustomSnackBar.showError(
            context,
            message:
                state.failure?.toLocalizedMessage(context) ??
                S.of(context).otpIncomplete,
          );
          _clearAndRefocusPin();
          _stopTimer();
        } else if (state.status == AuthStatus.otpAlreadyVerified) {
          CustomSnackBar.showSuccess(
            context,
            message:
                state.feedback?.toLocalizedMessage(context) ??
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
            message:
                state.feedback?.toLocalizedMessage(context) ??
                S.of(context).otpAlreadySentHint,
          );
        } else if (state.status == AuthStatus.otpResent) {
          CustomSnackBar.showSuccess(
            context,
            message:
                state.feedback?.toLocalizedMessage(context) ??
                S.of(context).otpResentSuccess,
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
                state.feedback?.toLocalizedMessage(context) ??
                S.of(context).otpVerifiedSuccessMessage,
          );
          final targetType = state.userType ?? widget.userType;
          if (targetType == UserType.jobSeeker) {
            if (_flowType == OtpFlowType.registration) {
              unawaited(SessionManager.setJobSeekerProfileCompleted(false));
              unawaited(Go.offAllNamed(NamedRoutes.jobSeekerProfileSetup));
            } else {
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
                state.feedback?.toLocalizedMessage(context) ??
                S.of(context).otpVerifiedSuccessMessage,
          );
          _showNewPasswordSheet();
        }
      },
      buildWhen: (prev, curr) =>
          prev.status != curr.status ||
          prev.resendOtpLoading != curr.resendOtpLoading,
      builder: (context, state) {
        final isLoading = state.isLoading;

        return Scaffold(
          backgroundColor: context.colors.surface,
          body: SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
              child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  padding: const EdgeInsets.symmetric(vertical: AppPadding.pH12),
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

                      20.szH,

                      Text(
                        s.otpTitle,
                        style: context.textTheme.titleLarge,
                      ),

                      6.szH,

                      Text(
                        s.otpSubtitle,
                        style: context.textTheme.bodyLarge?.copyWith(
                          color: context.colors.onSurfaceVariant,
                          height: 1.5,
                        ),
                      ),

                      if (_email.isNotEmpty) ...[
                        4.szH,
                        Text(
                          _email,
                          style: context.textTheme.titleMedium,
                        ),
                      ],

                      8.szH,

                      Text(
                        s.otpSpamHint,
                        style: context.textTheme.labelLarge?.copyWith(
                          color: context.colors.onSurfaceVariant,
                          fontWeight: FontWeight.w400,
                          height: 1.4,
                        ),
                      ),

                      28.szH,

                      CustomPinInput(
                        controller: _pinController,
                        focusNode: _pinFocusNode,
                        readOnly: isLoading || _isCheckingProfile,
                        onCompleted: (_) => _onVerifyPressed(),
                      ),

                      24.szH,

                      OtpTimerResendSection(
                        isLoading: state.resendOtpLoading,
                        secondsRemaining: _secondsRemaining,
                        onResend: _onResendPressed,
                      ),

                      32.szH,

                      CustomButton(
                        text: s.verifyAction,
                        isLoading: isLoading || _isCheckingProfile,
                        onPressed: (isLoading || _isCheckingProfile)
                            ? null
                            : _onVerifyPressed,
                      ),

                      16.szH,
                    ],
                  ),
              ),
            ),
          ),
        );
      },
    );
  }
}
