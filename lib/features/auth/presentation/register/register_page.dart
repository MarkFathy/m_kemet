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
import 'package:m_kemet/features/auth/domain/usecases/register/register_candidate_usecase.dart';
import 'package:m_kemet/features/auth/domain/usecases/register/register_company_usecase.dart';
import 'package:m_kemet/features/auth/presentation/otp_verification/otp_verification_page.dart';
import 'package:m_kemet/features/auth/presentation/register/widgets/candidate_register_fields.dart';
import 'package:m_kemet/features/auth/presentation/register/widgets/country_selection_bottom_sheet.dart';
import 'package:m_kemet/features/auth/presentation/register/widgets/date_picker_bottom_sheet.dart';
import 'package:m_kemet/features/auth/presentation/register/widgets/gender_selection_bottom_sheet.dart';
import 'package:m_kemet/features/auth/presentation/register/widgets/terms_and_privacy_row.dart';
import 'package:m_kemet/features/auth/presentation/shared/auth_l10n_mapper.dart';
import 'package:m_kemet/features/auth/presentation/shared/bloc/auth_bloc.dart';
import 'package:m_kemet/features/auth/presentation/shared/bloc/auth_state.dart';
import 'package:m_kemet/features/auth/presentation/shared/widgets/auth_header.dart';
import 'package:m_kemet/features/auth/presentation/shared/widgets/auth_role_badge.dart';
import 'package:m_kemet/features/auth/presentation/shared/widgets/auth_switch_prompt.dart';
import 'package:m_kemet/features/user_type_selection/domain/entities/user_type/user_type.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:material_ui/material_ui.dart';

class RegisterPage extends StatelessWidget {
  final UserType? userType;

  const RegisterPage({super.key, this.userType});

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
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(AppCircular.r20),
          ),
        ),
        backgroundColor: context.colors.surfaceContainerLowest,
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
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(AppCircular.r20),
          ),
        ),
        backgroundColor: context.colors.surfaceContainerLowest,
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
                state.feedback?.toLocalizedMessage(context) ??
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
                    autovalidateMode: _autoValidate
                        ? AutovalidateMode.onUserInteraction
                        : AutovalidateMode.disabled,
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

                        AuthHeader(
                          title: s.registerTitle,
                          subtitle: s.registerSubtitle,
                        ),

                        28.szH,

                        DefaultTextField(
                          controller: _nameController,
                          focusNode: _nameFocus,
                          onSubmitted: (_) => _emailFocus.requestFocus(),
                          label: isEmployer
                              ? s.companyNameLabel
                              : s.fullNameLabel,
                          hint: isEmployer ? s.companyNameHint : s.fullNameHint,
                          prefixIcon: Icon(
                            isEmployer
                                ? Icons.business_outlined
                                : Icons.person_outline_rounded,
                            color: iconColor,
                            size: 20,
                          ),
                          validator: (value) => Validators.validateName(
                            value,
                            emptyMessage: isEmployer
                                ? s.companyNameHint
                                : s.fullNameHint,
                            minLengthMessage: isEmployer
                                ? s.companyNameMinLength
                                : s.fullNameMinLength,
                          ),
                        ),

                        16.szH,

                        DefaultTextField(
                          controller: _emailController,
                          focusNode: _emailFocus,
                          onSubmitted: (_) => _phoneFocus.requestFocus(),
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

                        16.szH,

                        DefaultTextField(
                          controller: _phoneController,
                          focusNode: _phoneFocus,
                          onSubmitted: (_) => _passwordFocus.requestFocus(),
                          label: s.phoneLabel,
                          hint: s.phoneHint,
                          isPhone: true,
                          prefixIcon: Icon(
                            Icons.phone_outlined,
                            color: iconColor,
                            size: 20,
                          ),
                          validator: (value) => Validators.validatePhone(
                            value,
                            emptyMessage: s.phoneHint,
                            invalidMessage: s.phoneValidationMessage,
                          ),
                        ),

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

                        DefaultTextField(
                          controller: _passwordController,
                          focusNode: _passwordFocus,
                          onSubmitted: (_) =>
                              _confirmPasswordFocus.requestFocus(),
                          label: s.passwordLabel,
                          hint: s.passwordHint,
                          isPassword: true,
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

                        16.szH,

                        DefaultTextField(
                          controller: _confirmPasswordController,
                          focusNode: _confirmPasswordFocus,
                          label: s.confirmPasswordLabel,
                          hint: s.confirmPasswordHint,
                          isPassword: true,
                          action: TextInputAction.done,
                          onSubmitted: (_) => _onRegisterPressed(),
                          prefixIcon: Icon(
                            Icons.lock_reset_rounded,
                            color: iconColor,
                            size: 20,
                          ),
                          validator: (value) =>
                              Validators.validatePasswordConfirm(
                                value,
                                _passwordController.text,
                                emptyMessage: s.confirmPasswordHint,
                                mismatchMessage: s.confirmPasswordMismatch,
                              ),
                        ),

                        16.szH,

                        TermsAndPrivacyRow(
                          value: _termsAccepted,
                          onChanged: (val) =>
                              setState(() => _termsAccepted = val ?? false),
                        ),

                        20.szH,

                        CustomButton(
                          text: s.registerAction,
                          isLoading: isLoading,
                          onPressed: _onRegisterPressed,
                          backgroundColor: context.colors.primary,
                          textStyle: context.textTheme.titleMedium?.copyWith(
                            color: context.colors.onPrimary,
                            fontWeight: FontWeight.w700,
                          ),
                        ),

                        32.szH,

                        AuthSwitchPrompt(
                          promptText: s.alreadyHaveAccount,
                          actionText: s.signInNow,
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
            ),
          ),
        );
      },
    );
  }
}
