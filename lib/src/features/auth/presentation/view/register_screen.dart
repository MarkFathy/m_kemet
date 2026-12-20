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
import 'package:m_kemet/src/features/auth/domain/usecases/register_candidate_usecase.dart';
import 'package:m_kemet/src/features/auth/domain/usecases/register_company_usecase.dart';
import 'package:m_kemet/src/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:m_kemet/src/features/auth/presentation/bloc/auth_state.dart';
import 'package:m_kemet/src/features/auth/presentation/view/otp_verification_screen.dart';
import 'package:m_kemet/src/features/auth/presentation/widgets/auth_widgets.dart';
import 'package:m_kemet/src/features/user_type_selection/domain/entities/user_type.dart';
import 'package:material_ui/material_ui.dart';

class RegisterScreen extends StatelessWidget {
  final UserType? userType;

  const RegisterScreen({super.key, this.userType});

  @override
  Widget build(BuildContext context) {
    final selectedType = userType ?? UserType.jobSeeker;

    return BlocProvider<AuthBloc>(
      create: (context) {
        final bloc = sl<AuthBloc>()..setUserType(selectedType);
        unawaited(bloc.fetchGenders());
        unawaited(bloc.fetchCountries());
        return bloc;
      },
      child: _RegisterView(userType: selectedType),
    );
  }
}

class _RegisterView extends StatefulWidget {
  final UserType userType;

  const _RegisterView({required this.userType});

  @override
  State<_RegisterView> createState() => _RegisterViewState();
}

class _RegisterViewState extends State<_RegisterView> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _countryController = TextEditingController();
  final _dobController = TextEditingController();
  final _genderController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  final _nameFocus = FocusNode();
  final _emailFocus = FocusNode();
  final _phoneFocus = FocusNode();
  final _passwordFocus = FocusNode();
  final _confirmPasswordFocus = FocusNode();

  DateTime? _selectedDob;
  int? _selectedCountryId;
  int? _selectedGenderId;
  bool _termsAccepted = false;
  bool _autoValidate = false;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _countryController.dispose();
    _dobController.dispose();
    _genderController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    _nameFocus.dispose();
    _emailFocus.dispose();
    _phoneFocus.dispose();
    _passwordFocus.dispose();
    _confirmPasswordFocus.dispose();
    super.dispose();
  }

  void _onRegisterPressed() {
    setState(() {
      _autoValidate = true;
    });

    if (!(_formKey.currentState?.validate() ?? false)) {
      return;
    }

    if (!_termsAccepted) {
      CustomSnackBar.showError(
        context,
        message: S.of(context).acceptTermsRequired,
      );
      return;
    }

    final isEmployer = widget.userType == UserType.employer;
    final bloc = context.read<AuthBloc>();
    final phone = _phoneController.text.trim();

    if (isEmployer) {
      unawaited(
        bloc.registerCompany(
          RegisterCompanyParams(
            name: _nameController.text.trim(),
            email: _emailController.text.trim(),
            phone: phone.isNotEmpty ? phone : null,
            password: _passwordController.text,
            passwordConfirmation: _confirmPasswordController.text,
          ),
        ),
      );
    } else {
      unawaited(
        bloc.registerCandidate(
          RegisterCandidateParams(
            name: _nameController.text.trim(),
            email: _emailController.text.trim(),
            phone: phone.isNotEmpty ? phone : null,
            password: _passwordController.text,
            passwordConfirmation: _confirmPasswordController.text,
            currentCountryId: _selectedCountryId ?? 1,
            birthDate: _dobController.text.trim().isNotEmpty
                ? _dobController.text.trim()
                : '1996-05-15',
            genderId: _selectedGenderId ?? 1,
          ),
        ),
      );
    }
  }

  void _showCountrySheet() {
    final bloc = context.read<AuthBloc>();
    if (bloc.state.countries.isEmpty && !bloc.state.countriesLoading) {
      unawaited(bloc.fetchCountries());
    }
    unawaited(
      showModalBottomSheet<void>(
        context: context,
        isScrollControlled: true,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        backgroundColor: Colors.white,
        builder: (modalCtx) => BlocProvider<AuthBloc>.value(
          value: bloc,
          child: BlocBuilder<AuthBloc, AuthState>(
            buildWhen: (prev, curr) =>
                prev.countries != curr.countries ||
                prev.countriesLoading != curr.countriesLoading,
            builder: (_, state) => CountrySelectionBottomSheet(
              countries: state.countries,
              isLoading: state.countriesLoading,
              selectedCountryId: _selectedCountryId,
              onSelect: (country) {
                setState(() {
                  _selectedCountryId = country.id;
                  _countryController.text =
                      '${country.flag ?? ''} ${country.name}'.trim();
                });
              },
            ),
          ),
        ),
      ),
    );
  }

  void _showDateSheet() {
    unawaited(
      DatePickerBottomSheet.show(
        context,
        initialDate: _selectedDob,
        onConfirm: (date) {
          final formatted =
              '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
          setState(() {
            _selectedDob = date;
            _dobController.text = formatted;
          });
        },
      ),
    );
  }

  void _showGenderSheet() {
    final bloc = context.read<AuthBloc>();
    if (bloc.state.genders.isEmpty && !bloc.state.gendersLoading) {
      unawaited(bloc.fetchGenders());
    }
    unawaited(
      showModalBottomSheet<void>(
        context: context,
        isScrollControlled: true,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        backgroundColor: Colors.white,
        builder: (modalCtx) => BlocProvider<AuthBloc>.value(
          value: bloc,
          child: BlocBuilder<AuthBloc, AuthState>(
            buildWhen: (prev, curr) =>
                prev.genders != curr.genders ||
                prev.gendersLoading != curr.gendersLoading,
            builder: (_, state) => GenderSelectionBottomSheet(
              genders: state.genders,
              isLoading: state.gendersLoading,
              selectedGenderId: _selectedGenderId,
              onSelect: (gender) {
                setState(() {
                  _selectedGenderId = gender.id;
                  _genderController.text = gender.name;
                });
              },
            ),
          ),
        ),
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
        } else if (state.status == AuthStatus.otpRequired) {
          final email = state.pendingEmail ?? _emailController.text.trim();
          CustomSnackBar.showSuccess(
            context,
            message: state.successMessage ?? S.of(context).otpSentSuccess,
          );
          unawaited(
            Go.toNamed(
              NamedRoutes.otpVerification,
              arguments: OtpScreenArgs(
                email: email,
                userType: widget.userType,
                flowType: state.shouldAutoResendOtp
                    ? OtpFlowType.unverifiedLogin
                    : OtpFlowType.registration,
                autoResend: state.shouldAutoResendOtp,
              ),
            ),
          );
        } else if (state.status == AuthStatus.registerSuccess ||
            state.status == AuthStatus.loginSuccess ||
            state.status == AuthStatus.authenticated) {
          CustomSnackBar.showSuccess(
            context,
            message:
                state.successMessage ??
                S.of(context).registrationSuccessMessage,
          );
          if (isEmployer) {
            unawaited(Go.offAllNamed(NamedRoutes.companyMain));
          } else {
            unawaited(SessionManager.setJobSeekerProfileCompleted(false));
            unawaited(Go.offAllNamed(NamedRoutes.jobSeekerProfileSetup));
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
              autovalidateMode: _autoValidate
                  ? AutovalidateMode.onUserInteraction
                  : AutovalidateMode.disabled,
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

                  // Header
                  AuthHeader(
                    title: S.of(context).registerTitle,
                    subtitle: S.of(context).registerSubtitle,
                  ),

                  28.szH,

                  // Name / Company Field
                  DefaultTextField(
                    controller: _nameController,
                    focusNode: _nameFocus,
                    onSubmitted: (_) => _emailFocus.requestFocus(),
                    label: isEmployer
                        ? S.of(context).companyNameLabel
                        : S.of(context).fullNameLabel,
                    hint: isEmployer
                        ? S.of(context).companyNameHint
                        : S.of(context).fullNameHint,
                    prefixIcon: Icon(
                      isEmployer
                          ? Icons.business_outlined
                          : Icons.person_outline_rounded,
                      color: context.colors.onSurfaceVariant,
                      size: 20,
                    ),
                    validator: (value) => Validators.validateName(
                      value,
                      emptyMessage: isEmployer
                          ? S.of(context).companyNameHint
                          : S.of(context).fullNameHint,
                      minLengthMessage: isEmployer
                          ? S.of(context).companyNameMinLength
                          : S.of(context).fullNameMinLength,
                    ),
                  ),

                  16.szH,

                  // Primary Email Input
                  DefaultTextField(
                    controller: _emailController,
                    focusNode: _emailFocus,
                    onSubmitted: (_) => _phoneFocus.requestFocus(),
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

                  16.szH,

                  // Phone Input (additional profile contact data)
                  DefaultTextField(
                    controller: _phoneController,
                    focusNode: _phoneFocus,
                    onSubmitted: (_) => _passwordFocus.requestFocus(),
                    label: S.of(context).phoneLabel,
                    hint: S.of(context).phoneHint,
                    isPhone: true,
                    prefixIcon: const Icon(
                      Icons.phone_outlined,
                      color: AppColors.greyColor,
                      size: 20,
                    ),
                    validator: (value) => Validators.validatePhone(
                      value,
                      emptyMessage: S.of(context).phoneHint,
                      invalidMessage: S.of(context).phoneValidationMessage,
                    ),
                  ),

                  // Specific to Job Seeker
                  if (!isEmployer)
                    CandidateRegisterFields(
                      countryController: _countryController,
                      dobController: _dobController,
                      genderController: _genderController,
                      onCountryTap: _showCountrySheet,
                      onDobTap: _showDateSheet,
                      onGenderTap: _showGenderSheet,
                    ),

                  16.szH,

                  // Password Input
                  DefaultTextField(
                    controller: _passwordController,
                    focusNode: _passwordFocus,
                    onSubmitted: (_) => _confirmPasswordFocus.requestFocus(),
                    label: S.of(context).passwordLabel,
                    hint: S.of(context).passwordHint,
                    isPassword: true,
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

                  16.szH,

                  // Confirm Password Input
                  DefaultTextField(
                    controller: _confirmPasswordController,
                    focusNode: _confirmPasswordFocus,
                    label: S.of(context).confirmPasswordLabel,
                    hint: S.of(context).confirmPasswordHint,
                    isPassword: true,
                    action: TextInputAction.done,
                    onSubmitted: (_) => _onRegisterPressed(),
                    prefixIcon: const Icon(
                      Icons.lock_reset_rounded,
                      color: AppColors.greyColor,
                      size: 20,
                    ),
                    validator: (value) => Validators.validatePasswordConfirm(
                      value,
                      _passwordController.text,
                      emptyMessage: S.of(context).confirmPasswordHint,
                      mismatchMessage: S.of(context).confirmPasswordMismatch,
                    ),
                  ),

                  16.szH,

                  // Terms & Conditions Checkbox Row
                  TermsAndPrivacyRow(
                    value: _termsAccepted,
                    onChanged: (val) =>
                        setState(() => _termsAccepted = val ?? false),
                  ),

                  20.szH,

                  // Register Action Button
                  CustomButton(
                    text: S.of(context).registerAction,
                    isLoading: isLoading,
                    onPressed: _onRegisterPressed,
                    backgroundColor: context.colors.primary,
                    textStyle: context.textTheme.titleLarge?.copyWith(color: context.colors.onPrimary, fontSize: 18),
                  ),

                  32.szH,

                  // Login Toggle Prompt
                  AuthSwitchPrompt(
                    promptText: S.of(context).alreadyHaveAccount,
                    actionText: S.of(context).signInNow,
                    onAction: () => unawaited(
                      Go.offNamed(
                        NamedRoutes.login,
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
