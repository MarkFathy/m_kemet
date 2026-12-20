import 'dart:async';

import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:m_kemet/src/core/di/service_locator.dart';
import 'package:m_kemet/src/core/navigation/navigator.dart';
import 'package:m_kemet/src/core/services/notification_service.dart';
import 'package:m_kemet/src/features/auth/domain/usecases/delete_account_usecase.dart';
import 'package:m_kemet/src/features/auth/domain/usecases/forgot_password_usecase.dart';
import 'package:m_kemet/src/features/auth/domain/usecases/get_countries_usecase.dart';
import 'package:m_kemet/src/features/auth/domain/usecases/get_genders_usecase.dart';
import 'package:m_kemet/src/features/auth/domain/usecases/get_profile_usecase.dart';
import 'package:m_kemet/src/features/auth/domain/usecases/get_terms_usecase.dart';
import 'package:m_kemet/src/features/auth/domain/usecases/login_usecase.dart';
import 'package:m_kemet/src/features/auth/domain/usecases/logout_usecase.dart';
import 'package:m_kemet/src/features/auth/domain/usecases/register_candidate_usecase.dart';
import 'package:m_kemet/src/features/auth/domain/usecases/register_company_usecase.dart';
import 'package:m_kemet/src/features/auth/domain/usecases/resend_otp_usecase.dart';
import 'package:m_kemet/src/features/auth/domain/usecases/reset_password_usecase.dart';
import 'package:m_kemet/src/features/auth/domain/usecases/verify_otp_usecase.dart';
import 'package:m_kemet/src/features/auth/domain/usecases/verify_reset_otp_usecase.dart';
import 'package:m_kemet/src/features/auth/presentation/bloc/auth_event.dart';
import 'package:m_kemet/src/features/auth/presentation/bloc/auth_state.dart';
import 'package:m_kemet/src/features/auth/presentation/bloc/otp_cooldown_tracker.dart';
import 'package:m_kemet/src/features/auth/presentation/bloc/otp_failure_classifier.dart';
import 'package:m_kemet/src/features/user_type_selection/domain/entities/user_type.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final RegisterCandidateUseCase registerCandidateUseCase;
  final RegisterCompanyUseCase registerCompanyUseCase;
  final LoginUseCase loginUseCase;
  final VerifyOtpUseCase verifyOtpUseCase;
  final ResendOtpUseCase resendOtpUseCase;
  final ForgotPasswordUseCase forgotPasswordUseCase;
  final VerifyResetOtpUseCase verifyResetOtpUseCase;
  final ResetPasswordUseCase resetPasswordUseCase;
  final GetProfileUseCase getProfileUseCase;
  final LogoutUseCase logoutUseCase;
  final DeleteAccountUseCase deleteAccountUseCase;
  final GetGendersUseCase getGendersUseCase;
  final GetCountriesUseCase getCountriesUseCase;
  final GetTermsUseCase getTermsUseCase;

  AuthBloc({
    required this.registerCandidateUseCase,
    required this.registerCompanyUseCase,
    required this.loginUseCase,
    required this.verifyOtpUseCase,
    required this.resendOtpUseCase,
    required this.forgotPasswordUseCase,
    required this.verifyResetOtpUseCase,
    required this.resetPasswordUseCase,
    required this.getProfileUseCase,
    required this.logoutUseCase,
    required this.deleteAccountUseCase,
    required this.getGendersUseCase,
    required this.getCountriesUseCase,
    required this.getTermsUseCase,
  }) : super(const AuthState()) {
    on<AuthUserTypeSet>((e, emit) {
      if (isClosed) return;
      emit(
        state.copyWith(
          userType: e.userType,
          errorMessage: null,
          successMessage: null,
        ),
      );
    });
    on<AuthPendingEmailSet>((e, emit) {
      if (isClosed) return;
      emit(
        state.copyWith(
          pendingEmail: e.email.trim().toLowerCase(),
          errorMessage: null,
          successMessage: null,
        ),
      );
    });
    on<RegisterCandidateRequested>(
      _onRegisterCandidate,
      transformer: droppable(),
    );
    on<RegisterCompanyRequested>(_onRegisterCompany, transformer: droppable());
    on<LoginRequested>(_onLogin, transformer: droppable());
    on<OtpVerifyRequested>(_onOtpVerify, transformer: droppable());
    on<OtpResendRequested>(_onOtpResend, transformer: droppable());
    on<ResetOtpResendRequested>(_onResetOtpResend, transformer: droppable());
    on<ForgotPasswordRequested>(_onForgotPassword, transformer: droppable());
    on<ResetOtpVerifyRequested>(_onResetOtpVerify, transformer: droppable());
    on<PasswordResetRequested>(_onPasswordReset, transformer: droppable());
    on<ProfileFetchRequested>(_onProfileFetch);
    on<LogoutRequested>(_onLogout);
    on<DeleteAccountRequested>(_onDeleteAccount);
    on<GendersFetchRequested>(_onGendersFetch);
    on<CountriesFetchRequested>(_onCountriesFetch);
    on<TermsFetchRequested>(_onTermsFetch);
  }

  S get _l10n {
    try {
      final context = Go.navigatorKey.currentContext;
      if (context != null) {
        final s = S.maybeOf(context);
        if (s != null) return s;
      }
      return S.current;
    } on Object catch (_) {
      return S();
    }
  }

  String _getMismatchErrorMessage(UserType expectedUserType) =>
      expectedUserType == UserType.jobSeeker
      ? _l10n.userTypeMismatchCompanyError
      : _l10n.userTypeMismatchCandidateError;

  String _normalizeEmail(String email) => email.trim().toLowerCase();

  void _syncFcmTokenSafely() {
    if (sl.isRegistered<NotificationService>()) {
      unawaited(sl<NotificationService>().syncFcmToken());
    }
  }

  // ── Stable public facades (existing call sites) ────────────────────────────

  void setUserType(UserType userType) {
    if (isClosed) return;
    add(AuthUserTypeSet(userType));
  }

  void setPendingEmail(String email) {
    if (isClosed) return;
    add(AuthPendingEmailSet(email));
  }

  Future<void> registerCandidate(RegisterCandidateParams params) async {
    if (isClosed) return;
    add(RegisterCandidateRequested(params));
  }

  Future<void> registerCompany(RegisterCompanyParams params) async {
    if (isClosed) return;
    add(RegisterCompanyRequested(params));
  }

  Future<void> login({
    required String email,
    required String password,
    UserType? fallbackUserType,
  }) async {
    if (isClosed) return;
    add(
      LoginRequested(
        email: email,
        password: password,
        fallbackUserType: fallbackUserType,
      ),
    );
  }

  Future<void> verifyOtp({
    required String email,
    required String code,
    UserType? userType,
  }) async {
    if (isClosed) return;
    add(OtpVerifyRequested(email: email, code: code, userType: userType));
  }

  Future<void> resendOtp(String email, {bool isAutoResend = false}) async {
    if (isClosed) return;
    add(OtpResendRequested(email, isAutoResend: isAutoResend));
  }

  Future<void> resendResetOtp(String email) async {
    if (isClosed) return;
    add(ResetOtpResendRequested(email));
  }

  Future<void> forgotPassword(String email) async {
    if (isClosed) return;
    add(ForgotPasswordRequested(email));
  }

  Future<void> verifyResetOtp({
    required String email,
    required String code,
  }) async {
    if (isClosed) return;
    add(ResetOtpVerifyRequested(email: email, code: code));
  }

  Future<void> resetPassword(ResetPasswordParams params) async {
    if (isClosed) return;
    add(PasswordResetRequested(params));
  }

  Future<void> getProfile() async {
    if (isClosed) return;
    add(const ProfileFetchRequested());
  }

  Future<void> logout() async {
    if (isClosed) return;
    final completer = Completer<void>();
    add(LogoutRequested(completion: completer));
    await completer.future;
  }

  Future<bool> deleteAccount() async {
    if (isClosed) return false;
    final completer = Completer<bool>();
    add(DeleteAccountRequested(completion: completer));
    return completer.future;
  }

  Future<void> fetchGenders() async {
    if (isClosed) return;
    add(const GendersFetchRequested());
  }

  Future<void> fetchCountries() async {
    if (isClosed) return;
    add(const CountriesFetchRequested());
  }

  Future<void> fetchTerms() async {
    if (isClosed) return;
    add(const TermsFetchRequested());
  }

  // ── Handlers ───────────────────────────────────────────────────────────────

  Future<void> _onRegisterCandidate(
    RegisterCandidateRequested event,
    Emitter<AuthState> emit,
  ) async {
    if (isClosed || emit.isDone) return;
    final normalizedEmail = _normalizeEmail(event.params.email);
    emit(
      state.copyWith(
        status: AuthStatus.loading,
        errorMessage: null,
        successMessage: null,
        shouldAutoResendOtp: false,
      ),
    );
    final result = await registerCandidateUseCase(
      event.params.copyWith(email: normalizedEmail),
    );
    if (emit.isDone) return;
    await result.fold(
      (failure) async {
        final ex = failure.serverException;
        if (OtpFailureClassifier.isUnverifiedAccountError(ex)) {
          emit(
            state.copyWith(
              status: AuthStatus.otpRequired,
              pendingEmail: normalizedEmail,
              userType: UserType.jobSeeker,
              shouldAutoResendOtp: true,
              otpCooldownSeconds: OtpCooldownTracker.remainingSeconds(
                normalizedEmail,
              ),
              successMessage: ex.message,
              errorMessage: null,
            ),
          );
          return;
        }
        emit(
          state.copyWith(
            status: AuthStatus.error,
            errorMessage: ex.message,
            successMessage: null,
          ),
        );
      },
      (authEntity) async {
        final hasVerifiedToken =
            !authEntity.requiresOtp &&
            authEntity.accessToken != null &&
            authEntity.accessToken!.isNotEmpty &&
            authEntity.user?.isVerified != false;

        if (!hasVerifiedToken) {
          OtpCooldownTracker.recordSent(normalizedEmail);
          emit(
            state.copyWith(
              status: AuthStatus.otpRequired,
              errorMessage: null,
              authEntity: authEntity,
              user: authEntity.user,
              pendingEmail: normalizedEmail,
              userType: UserType.jobSeeker,
              shouldAutoResendOtp: false,
              otpCooldownSeconds: OtpCooldownTracker.defaultCooldownSeconds,
              successMessage: authEntity.message ?? _l10n.otpSentSuccess,
            ),
          );
          return;
        }

        emit(
          state.copyWith(
            status: AuthStatus.registerSuccess,
            errorMessage: null,
            authEntity: authEntity,
            user: authEntity.user,
            pendingEmail: normalizedEmail,
            userType: UserType.jobSeeker,
            shouldAutoResendOtp: false,
            successMessage:
                authEntity.message ?? _l10n.registrationSuccessMessage,
          ),
        );
        _syncFcmTokenSafely();
      },
    );
  }

  Future<void> _onRegisterCompany(
    RegisterCompanyRequested event,
    Emitter<AuthState> emit,
  ) async {
    if (isClosed || emit.isDone) return;
    final normalizedEmail = _normalizeEmail(event.params.email);
    emit(
      state.copyWith(
        status: AuthStatus.loading,
        errorMessage: null,
        successMessage: null,
        shouldAutoResendOtp: false,
      ),
    );
    final result = await registerCompanyUseCase(
      event.params.copyWith(email: normalizedEmail),
    );
    if (emit.isDone) return;
    await result.fold(
      (failure) async {
        final ex = failure.serverException;
        if (OtpFailureClassifier.isUnverifiedAccountError(ex)) {
          emit(
            state.copyWith(
              status: AuthStatus.otpRequired,
              pendingEmail: normalizedEmail,
              userType: UserType.employer,
              shouldAutoResendOtp: true,
              otpCooldownSeconds: OtpCooldownTracker.remainingSeconds(
                normalizedEmail,
              ),
              successMessage: ex.message,
              errorMessage: null,
            ),
          );
          return;
        }
        emit(
          state.copyWith(
            status: AuthStatus.error,
            errorMessage: ex.message,
            successMessage: null,
          ),
        );
      },
      (authEntity) async {
        final hasVerifiedToken =
            !authEntity.requiresOtp &&
            authEntity.accessToken != null &&
            authEntity.accessToken!.isNotEmpty &&
            authEntity.user?.isVerified != false;

        if (!hasVerifiedToken) {
          OtpCooldownTracker.recordSent(normalizedEmail);
          emit(
            state.copyWith(
              status: AuthStatus.otpRequired,
              errorMessage: null,
              authEntity: authEntity,
              user: authEntity.user,
              pendingEmail: normalizedEmail,
              userType: UserType.employer,
              shouldAutoResendOtp: false,
              otpCooldownSeconds: OtpCooldownTracker.defaultCooldownSeconds,
              successMessage: authEntity.message ?? _l10n.otpSentSuccess,
            ),
          );
          return;
        }

        emit(
          state.copyWith(
            status: AuthStatus.registerSuccess,
            errorMessage: null,
            authEntity: authEntity,
            user: authEntity.user,
            pendingEmail: normalizedEmail,
            userType: UserType.employer,
            shouldAutoResendOtp: false,
            successMessage:
                authEntity.message ?? _l10n.registrationSuccessMessage,
          ),
        );
        _syncFcmTokenSafely();
      },
    );
  }

  Future<void> _onLogin(LoginRequested event, Emitter<AuthState> emit) async {
    if (isClosed || emit.isDone) return;
    final normalizedEmail = _normalizeEmail(event.email);
    emit(
      state.copyWith(
        status: AuthStatus.loading,
        errorMessage: null,
        successMessage: null,
        shouldAutoResendOtp: false,
      ),
    );
    final expectedType = event.fallbackUserType ?? state.userType;
    final result = await loginUseCase(
      LoginParams(
        email: normalizedEmail,
        password: event.password,
        expectedUserType: expectedType,
      ),
    );
    if (emit.isDone) return;
    await result.fold(
      (failure) async {
        final ex = failure.serverException;
        if (OtpFailureClassifier.isUnverifiedAccountError(ex)) {
          emit(
            state.copyWith(
              status: AuthStatus.otpRequired,
              pendingEmail: normalizedEmail,
              userType: expectedType ?? UserType.jobSeeker,
              shouldAutoResendOtp: true,
              otpCooldownSeconds: OtpCooldownTracker.remainingSeconds(
                normalizedEmail,
              ),
              successMessage: ex.message,
              errorMessage: null,
            ),
          );
          return;
        }
        emit(
          state.copyWith(
            status: AuthStatus.error,
            errorMessage: ex.message,
            successMessage: null,
          ),
        );
      },
      (authEntity) async {
        final requiresVerification =
            authEntity.requiresOtp ||
            authEntity.accessToken == null ||
            authEntity.accessToken!.isEmpty ||
            authEntity.user?.isVerified == false;

        if (requiresVerification) {
          emit(
            state.copyWith(
              status: AuthStatus.otpRequired,
              pendingEmail: normalizedEmail,
              userType:
                  authEntity.user?.userType ??
                  expectedType ??
                  UserType.jobSeeker,
              shouldAutoResendOtp: true,
              otpCooldownSeconds: OtpCooldownTracker.remainingSeconds(
                normalizedEmail,
              ),
              successMessage: authEntity.message,
              errorMessage: null,
            ),
          );
          return;
        }

        final accountType = authEntity.user?.userType;
        if (expectedType != null &&
            accountType != null &&
            accountType != expectedType) {
          await logoutUseCase();
          if (emit.isDone) return;
          emit(
            state.copyWith(
              status: AuthStatus.error,
              errorMessage: _getMismatchErrorMessage(expectedType),
              successMessage: null,
            ),
          );
          return;
        }

        final resolvedUserType =
            accountType ?? expectedType ?? UserType.jobSeeker;
        emit(
          state.copyWith(
            status: AuthStatus.loginSuccess,
            errorMessage: null,
            authEntity: authEntity,
            user: authEntity.user,
            userType: resolvedUserType,
            shouldAutoResendOtp: false,
            successMessage: authEntity.message ?? _l10n.loginSuccessMessage,
          ),
        );
        _syncFcmTokenSafely();
      },
    );
  }

  Future<void> _onOtpVerify(
    OtpVerifyRequested event,
    Emitter<AuthState> emit,
  ) async {
    if (isClosed || emit.isDone) return;
    final normalizedEmail = _normalizeEmail(event.email);
    final normalizedCode = OtpFailureClassifier.normalizeOtpCode(event.code);

    emit(
      state.copyWith(
        status: AuthStatus.loading,
        errorMessage: null,
        successMessage: null,
      ),
    );
    final expectedType = event.userType ?? state.userType;
    final result = await verifyOtpUseCase(
      VerifyOtpParams(
        email: normalizedEmail,
        code: normalizedCode,
        expectedUserType: expectedType,
      ),
    );
    if (emit.isDone) return;
    await result.fold(
      (failure) async {
        final ex = failure.serverException;
        if (OtpFailureClassifier.isAlreadyVerifiedError(ex)) {
          OtpCooldownTracker.clear(normalizedEmail);
          emit(
            state.copyWith(
              status: AuthStatus.otpAlreadyVerified,
              pendingEmail: normalizedEmail,
              successMessage: ex.message,
              errorMessage: null,
            ),
          );
          return;
        }
        if (OtpFailureClassifier.isExpiredOtpError(ex)) {
          OtpCooldownTracker.clear(normalizedEmail);
          emit(
            state.copyWith(
              status: AuthStatus.otpExpired,
              otpCooldownSeconds: 0,
              errorMessage: ex.message,
              successMessage: null,
            ),
          );
          return;
        }
        emit(
          state.copyWith(
            status: AuthStatus.error,
            errorMessage: ex.message,
            successMessage: null,
          ),
        );
      },
      (authEntity) async {
        final accountType = authEntity.user?.userType;
        if (expectedType != null &&
            accountType != null &&
            accountType != expectedType) {
          await logoutUseCase();
          if (emit.isDone) return;
          emit(
            state.copyWith(
              status: AuthStatus.error,
              errorMessage: _getMismatchErrorMessage(expectedType),
              successMessage: null,
            ),
          );
          return;
        }

        OtpCooldownTracker.clear(normalizedEmail);
        emit(
          state.copyWith(
            status: AuthStatus.otpVerified,
            errorMessage: null,
            authEntity: authEntity,
            user: authEntity.user,
            userType: accountType ?? expectedType ?? state.userType,
            shouldAutoResendOtp: false,
            successMessage:
                authEntity.message ?? _l10n.otpVerifiedSuccessMessage,
          ),
        );
        _syncFcmTokenSafely();
      },
    );
  }

  Future<void> _onOtpResend(
    OtpResendRequested event,
    Emitter<AuthState> emit,
  ) async {
    if (isClosed || emit.isDone) return;
    final normalizedEmail = _normalizeEmail(event.email);
    final localRemaining = OtpCooldownTracker.remainingSeconds(normalizedEmail);
    if (localRemaining > 0) {
      emit(
        state.copyWith(
          status: AuthStatus.otpCooldownActive,
          resendOtpLoading: false,
          otpCooldownSeconds: localRemaining,
          errorMessage: null,
          successMessage: null,
        ),
      );
      return;
    }

    emit(
      state.copyWith(
        resendOtpLoading: true,
        errorMessage: null,
        successMessage: null,
      ),
    );
    final result = await resendOtpUseCase(
      ResendOtpParams(email: normalizedEmail),
    );
    if (emit.isDone) return;
    result.fold(
      (failure) {
        final ex = failure.serverException;
        if (OtpFailureClassifier.isAlreadyVerifiedError(ex)) {
          OtpCooldownTracker.clear(normalizedEmail);
          emit(
            state.copyWith(
              resendOtpLoading: false,
              status: AuthStatus.otpAlreadyVerified,
              pendingEmail: normalizedEmail,
              successMessage: ex.message,
              errorMessage: null,
            ),
          );
          return;
        }
        final cooldown = OtpFailureClassifier.extractCooldownSeconds(ex);
        if (cooldown != null) {
          OtpCooldownTracker.recordSent(normalizedEmail, seconds: cooldown);
          emit(
            state.copyWith(
              resendOtpLoading: false,
              status: AuthStatus.otpCooldownActive,
              otpCooldownSeconds: cooldown,
              successMessage: ex.message,
              errorMessage: null,
            ),
          );
          return;
        }
        emit(
          state.copyWith(
            resendOtpLoading: false,
            status: AuthStatus.error,
            otpCooldownSeconds: 0,
            errorMessage: ex.message,
            successMessage: null,
          ),
        );
      },
      (msg) {
        OtpCooldownTracker.recordSent(normalizedEmail);
        emit(
          state.copyWith(
            resendOtpLoading: false,
            status: AuthStatus.otpResent,
            otpCooldownSeconds: OtpCooldownTracker.defaultCooldownSeconds,
            errorMessage: null,
            successMessage: msg,
          ),
        );
      },
    );
  }

  Future<void> _onResetOtpResend(
    ResetOtpResendRequested event,
    Emitter<AuthState> emit,
  ) async {
    if (isClosed || emit.isDone) return;
    final normalizedEmail = _normalizeEmail(event.email);
    final localRemaining = OtpCooldownTracker.remainingSeconds(
      normalizedEmail,
      bucket: OtpCooldownTracker.passwordResetBucket,
    );
    if (localRemaining > 0) {
      emit(
        state.copyWith(
          status: AuthStatus.otpCooldownActive,
          resendOtpLoading: false,
          otpCooldownSeconds: localRemaining,
          errorMessage: null,
          successMessage: null,
        ),
      );
      return;
    }

    emit(
      state.copyWith(
        resendOtpLoading: true,
        errorMessage: null,
        successMessage: null,
      ),
    );
    final result = await forgotPasswordUseCase(
      ForgotPasswordParams(email: normalizedEmail),
    );
    if (emit.isDone) return;
    result.fold(
      (failure) {
        final ex = failure.serverException;
        final cooldown = OtpFailureClassifier.extractCooldownSeconds(ex);
        if (cooldown != null) {
          OtpCooldownTracker.recordSent(
            normalizedEmail,
            bucket: OtpCooldownTracker.passwordResetBucket,
            seconds: cooldown,
          );
          emit(
            state.copyWith(
              resendOtpLoading: false,
              status: AuthStatus.otpCooldownActive,
              otpCooldownSeconds: cooldown,
              successMessage: ex.message,
              errorMessage: null,
            ),
          );
          return;
        }
        emit(
          state.copyWith(
            resendOtpLoading: false,
            status: AuthStatus.error,
            otpCooldownSeconds: 0,
            errorMessage: ex.message,
            successMessage: null,
          ),
        );
      },
      (msg) {
        OtpCooldownTracker.recordSent(
          normalizedEmail,
          bucket: OtpCooldownTracker.passwordResetBucket,
        );
        emit(
          state.copyWith(
            resendOtpLoading: false,
            status: AuthStatus.otpResent,
            otpCooldownSeconds: OtpCooldownTracker.defaultCooldownSeconds,
            errorMessage: null,
            successMessage: msg,
          ),
        );
      },
    );
  }

  Future<void> _onForgotPassword(
    ForgotPasswordRequested event,
    Emitter<AuthState> emit,
  ) async {
    if (isClosed) return;
    final normalizedEmail = _normalizeEmail(event.email);
    emit(
      state.copyWith(
        status: AuthStatus.loading,
        errorMessage: null,
        successMessage: null,
      ),
    );
    final result = await forgotPasswordUseCase(
      ForgotPasswordParams(email: normalizedEmail),
    );
    if (emit.isDone) return;
    result.fold(
      (failure) => emit(
        state.copyWith(
          status: AuthStatus.error,
          errorMessage: failure.serverException.message,
          successMessage: null,
        ),
      ),
      (msg) {
        OtpCooldownTracker.recordSent(
          normalizedEmail,
          bucket: OtpCooldownTracker.passwordResetBucket,
        );
        emit(
          state.copyWith(
            status: AuthStatus.otpSent,
            errorMessage: null,
            pendingEmail: normalizedEmail,
            otpCooldownSeconds: OtpCooldownTracker.defaultCooldownSeconds,
            successMessage: msg,
          ),
        );
      },
    );
  }

  Future<void> _onResetOtpVerify(
    ResetOtpVerifyRequested event,
    Emitter<AuthState> emit,
  ) async {
    if (isClosed) return;
    final normalizedEmail = _normalizeEmail(event.email);
    final normalizedCode = OtpFailureClassifier.normalizeOtpCode(event.code);

    emit(
      state.copyWith(
        status: AuthStatus.loading,
        errorMessage: null,
        successMessage: null,
      ),
    );
    final result = await verifyResetOtpUseCase(
      VerifyOtpParams(email: normalizedEmail, code: normalizedCode),
    );
    if (emit.isDone) return;
    result.fold(
      (failure) {
        final ex = failure.serverException;
        if (OtpFailureClassifier.isExpiredOtpError(ex)) {
          OtpCooldownTracker.clear(
            normalizedEmail,
            bucket: OtpCooldownTracker.passwordResetBucket,
          );
          emit(
            state.copyWith(
              status: AuthStatus.otpExpired,
              otpCooldownSeconds: 0,
              errorMessage: ex.message,
              successMessage: null,
            ),
          );
          return;
        }
        emit(
          state.copyWith(
            status: AuthStatus.error,
            errorMessage: ex.message,
            successMessage: null,
          ),
        );
      },
      (msg) => emit(
        state.copyWith(
          status: AuthStatus.resetOtpVerified,
          errorMessage: null,
          pendingEmail: normalizedEmail,
          successMessage: msg,
        ),
      ),
    );
  }

  Future<void> _onPasswordReset(
    PasswordResetRequested event,
    Emitter<AuthState> emit,
  ) async {
    if (isClosed) return;
    final normalizedEmail = _normalizeEmail(event.params.email);
    final normalizedCode = OtpFailureClassifier.normalizeOtpCode(
      event.params.code,
    );
    emit(
      state.copyWith(
        resetPasswordLoading: true,
        errorMessage: null,
        successMessage: null,
      ),
    );
    final result = await resetPasswordUseCase(
      event.params.copyWith(email: normalizedEmail, code: normalizedCode),
    );
    if (emit.isDone) return;
    result.fold(
      (failure) => emit(
        state.copyWith(
          resetPasswordLoading: false,
          status: AuthStatus.error,
          errorMessage: failure.serverException.message,
          successMessage: null,
        ),
      ),
      (msg) {
        OtpCooldownTracker.clear(
          normalizedEmail,
          bucket: OtpCooldownTracker.passwordResetBucket,
        );
        emit(
          state.copyWith(
            resetPasswordLoading: false,
            status: AuthStatus.passwordResetSuccess,
            errorMessage: null,
            successMessage: msg,
          ),
        );
      },
    );
  }

  Future<void> _onProfileFetch(
    ProfileFetchRequested event,
    Emitter<AuthState> emit,
  ) async {
    if (isClosed) return;
    emit(
      state.copyWith(
        status: AuthStatus.loading,
        errorMessage: null,
        successMessage: null,
      ),
    );
    final result = await getProfileUseCase();
    if (emit.isDone) return;
    result.fold(
      (failure) => emit(
        state.copyWith(
          status: AuthStatus.error,
          errorMessage: failure.serverException.message,
          successMessage: null,
        ),
      ),
      (user) => emit(
        state.copyWith(
          status: AuthStatus.authenticated,
          user: user,
          userType: user.userType,
          errorMessage: null,
          successMessage: null,
        ),
      ),
    );
  }

  Future<void> _onLogout(LogoutRequested event, Emitter<AuthState> emit) async {
    try {
      if (isClosed) return;
      emit(
        state.copyWith(
          status: AuthStatus.loading,
          errorMessage: null,
          successMessage: null,
        ),
      );
      await logoutUseCase();
      if (emit.isDone) return;
      emit(const AuthState(status: AuthStatus.unauthenticated));
      _syncFcmTokenSafely();
    } finally {
      _complete(event.completion);
    }
  }

  Future<void> _onDeleteAccount(
    DeleteAccountRequested event,
    Emitter<AuthState> emit,
  ) async {
    var success = false;
    try {
      if (isClosed) return;
      emit(
        state.copyWith(
          status: AuthStatus.loading,
          errorMessage: null,
          successMessage: null,
        ),
      );
      final result = await deleteAccountUseCase();
      if (emit.isDone) return;
      success = result.fold(
        (failure) {
          emit(
            state.copyWith(
              status: AuthStatus.error,
              errorMessage: failure.serverException.message,
              successMessage: null,
            ),
          );
          return false;
        },
        (_) {
          emit(const AuthState(status: AuthStatus.unauthenticated));
          _syncFcmTokenSafely();
          return true;
        },
      );
    } finally {
      _complete(event.completion, success);
    }
  }

  Future<void> _onGendersFetch(
    GendersFetchRequested event,
    Emitter<AuthState> emit,
  ) async {
    if (isClosed) return;
    emit(
      state.copyWith(
        gendersLoading: true,
        errorMessage: null,
        successMessage: null,
      ),
    );
    final result = await getGendersUseCase();
    if (emit.isDone) return;
    result.fold(
      (failure) => emit(
        state.copyWith(
          gendersLoading: false,
          errorMessage: failure.serverException.message,
          successMessage: null,
        ),
      ),
      (genders) => emit(
        state.copyWith(
          gendersLoading: false,
          genders: genders,
          errorMessage: null,
          successMessage: null,
        ),
      ),
    );
  }

  Future<void> _onCountriesFetch(
    CountriesFetchRequested event,
    Emitter<AuthState> emit,
  ) async {
    if (isClosed) return;
    emit(
      state.copyWith(
        countriesLoading: true,
        errorMessage: null,
        successMessage: null,
      ),
    );
    final result = await getCountriesUseCase();
    if (emit.isDone) return;
    result.fold(
      (failure) => emit(
        state.copyWith(
          countriesLoading: false,
          errorMessage: failure.serverException.message,
          successMessage: null,
        ),
      ),
      (countries) => emit(
        state.copyWith(
          countriesLoading: false,
          countries: countries,
          errorMessage: null,
          successMessage: null,
        ),
      ),
    );
  }

  Future<void> _onTermsFetch(
    TermsFetchRequested event,
    Emitter<AuthState> emit,
  ) async {
    if (isClosed) return;
    emit(
      state.copyWith(
        termsLoading: true,
        errorMessage: null,
        successMessage: null,
      ),
    );
    final result = await getTermsUseCase();
    if (emit.isDone) return;
    result.fold(
      (failure) => emit(
        state.copyWith(
          termsLoading: false,
          errorMessage: failure.serverException.message,
          successMessage: null,
        ),
      ),
      (terms) => emit(
        state.copyWith(
          termsLoading: false,
          terms: terms,
          errorMessage: null,
          successMessage: null,
        ),
      ),
    );
  }

  void _complete(Completer<dynamic>? completer, [bool? value]) {
    if (completer == null || completer.isCompleted) return;
    if (value == null) {
      (completer as Completer<void>).complete();
    } else {
      (completer as Completer<bool>).complete(value);
    }
  }
}
