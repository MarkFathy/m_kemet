import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:m_kemet/src/core/bloc/app_bloc.dart';
import 'package:m_kemet/src/core/bloc/app_state.dart';
import 'package:m_kemet/src/core/di/service_locator.dart';
import 'package:m_kemet/src/core/extensions/context_extension.dart';
import 'package:m_kemet/src/core/extensions/sized_box_helper.dart';
import 'package:m_kemet/src/core/helpers/arab_currencies.dart';
import 'package:m_kemet/src/core/navigation/named_routes.dart';
import 'package:m_kemet/src/core/navigation/navigator.dart';
import 'package:m_kemet/src/core/responsive/responsive.dart';
import 'package:m_kemet/src/core/services/session_manager.dart';
import 'package:m_kemet/src/core/theme/app_sizes.dart';
import 'package:m_kemet/src/core/theme/color_manager.dart';
import 'package:m_kemet/src/core/widgets/buttons/language_switcher_button.dart';
import 'package:m_kemet/src/core/widgets/feedback/app_progress_indicator.dart';
import 'package:m_kemet/src/core/widgets/feedback/custom_snack_bar.dart';
import 'package:m_kemet/src/core/widgets/feedback/network_error_widget.dart';
import 'package:m_kemet/src/core/widgets/layout/app_scaffold.dart';
import 'package:m_kemet/src/core/widgets/sheets/confirm_action_bottom_sheet.dart';
import 'package:m_kemet/src/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:m_kemet/src/features/job_seeker/domain/usecases/get_job_seeker_lookups_usecase.dart';
import 'package:m_kemet/src/features/job_seeker/presentation/bloc/job_seeker_profile_bloc.dart';
import 'package:m_kemet/src/features/job_seeker/presentation/bloc/job_seeker_profile_state.dart';
import 'package:m_kemet/src/features/job_seeker/presentation/widgets/profile_setup/documents_upload_section.dart';
import 'package:m_kemet/src/features/job_seeker/presentation/widgets/profile_setup/intro_video_upload_card.dart';
import 'package:m_kemet/src/features/job_seeker/presentation/widgets/profile_setup/professional_data_section.dart';
import 'package:m_kemet/src/features/job_seeker/presentation/widgets/profile_setup/profile_completion_gauge_card.dart';
import 'package:material_ui/material_ui.dart';

class JobSeekerProfileSetupScreen extends StatelessWidget {
  const JobSeekerProfileSetupScreen({super.key});

  @override
  Widget build(BuildContext context) => MultiBlocProvider(
    providers: [
      BlocProvider(
        create: (_) {
          final bloc = sl<JobSeekerProfileBloc>();
          unawaited(bloc.loadInitialData());
          return bloc;
        },
      ),
      BlocProvider(create: (_) => sl<AuthBloc>()),
    ],
    child: const _JobSeekerProfileSetupView(),
  );
}

class _JobSeekerProfileSetupView extends StatefulWidget {
  const _JobSeekerProfileSetupView();

  @override
  State<_JobSeekerProfileSetupView> createState() =>
      _JobSeekerProfileSetupViewState();
}

class _JobSeekerProfileSetupViewState
    extends State<_JobSeekerProfileSetupView> {
  // Professional Data Controllers
  final _nameController = TextEditingController();
  final _professionController = TextEditingController();
  final _specializationController = TextEditingController();
  final _experienceYearsController = TextEditingController();
  final _qualificationController = TextEditingController();
  final _languagesController = TextEditingController();
  final _skillsController = TextEditingController();
  final _previousExperienceController = TextEditingController();
  final _expectedSalaryController = TextEditingController();
  final _targetCountriesController = TextEditingController();

  ArabCurrency _selectedCurrency = ArabCurrencies.egp;
  bool _isDataPopulated = false;

  @override
  void dispose() {
    _nameController.dispose();
    _professionController.dispose();
    _specializationController.dispose();
    _experienceYearsController.dispose();
    _qualificationController.dispose();
    _languagesController.dispose();
    _skillsController.dispose();
    _previousExperienceController.dispose();
    _expectedSalaryController.dispose();
    _targetCountriesController.dispose();
    super.dispose();
  }

  bool _isProfileComplete(JobSeekerProfileState state) {
    // 1. Any upload in progress prevents submission
    if (state.isAnyDocumentUploading) {
      return false;
    }

    // 2. All documents and media must be fully and successfully uploaded
    if (!state.areAllDocumentsUploaded) {
      return false;
    }

    // 3. All professional data must be filled
    final hasProfession =
        state.selectedProfession != null ||
        _professionController.text.trim().isNotEmpty;
    final hasSpecialization = _specializationController.text.trim().isNotEmpty;
    final hasExperience =
        state.selectedExperienceLevel != null ||
        _experienceYearsController.text.trim().isNotEmpty;
    final hasQualification =
        state.selectedQualification != null ||
        _qualificationController.text.trim().isNotEmpty;
    final hasLanguages =
        state.languages.isNotEmpty ||
        _languagesController.text.trim().isNotEmpty;
    final hasSkills =
        state.skills.isNotEmpty || _skillsController.text.trim().isNotEmpty;
    final hasSalary = _expectedSalaryController.text.trim().isNotEmpty;
    final hasSummary = _previousExperienceController.text.trim().isNotEmpty;
    final hasTargetCountries =
        state.selectedTargetCountries.isNotEmpty ||
        _targetCountriesController.text.trim().isNotEmpty;

    return hasProfession &&
        hasSpecialization &&
        hasExperience &&
        hasQualification &&
        hasLanguages &&
        hasSkills &&
        hasSalary &&
        hasSummary &&
        hasTargetCountries;
  }

  double _calculateCompletionPercentage(JobSeekerProfileState state) {
    const total = 13;
    var earned = 0;

    // Media & Docs (4)
    if (state.isPersonalPhotoUploaded) earned++;
    if (state.isIdentityDocumentUploaded) earned++;
    if (state.isCvUploaded) earned++;
    if (state.isVideoUploaded) earned++;

    // Data (9)
    if (state.selectedProfession != null ||
        _professionController.text.trim().isNotEmpty) {
      earned++;
    }
    if (_specializationController.text.trim().isNotEmpty) earned++;
    if (state.selectedExperienceLevel != null ||
        _experienceYearsController.text.trim().isNotEmpty) {
      earned++;
    }
    if (state.selectedQualification != null ||
        _qualificationController.text.trim().isNotEmpty) {
      earned++;
    }
    if (state.languages.isNotEmpty ||
        _languagesController.text.trim().isNotEmpty) {
      earned++;
    }
    if (state.skills.isNotEmpty || _skillsController.text.trim().isNotEmpty) {
      earned++;
    }
    if (_expectedSalaryController.text.trim().isNotEmpty) earned++;
    if (_previousExperienceController.text.trim().isNotEmpty) earned++;
    if (state.selectedTargetCountries.isNotEmpty ||
        _targetCountriesController.text.trim().isNotEmpty) {
      earned++;
    }

    return (earned / total).clamp(0.0, 1.0);
  }

  void _populateProfileData(JobSeekerProfileState state) {
    if (_isDataPopulated) return;
    final profile = state.profileDetail;
    if (profile == null) return;

    if (profile.name != null && profile.name!.isNotEmpty) {
      _nameController.text = profile.name!;
    }
    if (state.selectedProfession != null) {
      _professionController.text = state.selectedProfession!.name;
    }
    if (profile.subSpecialization != null) {
      _specializationController.text = profile.subSpecialization!;
    }
    if (state.selectedExperienceLevel != null) {
      _experienceYearsController.text = state.selectedExperienceLevel!.name;
    } else if (profile.experienceYears != null) {
      _experienceYearsController.text = '${profile.experienceYears}';
    }
    if (state.selectedQualification != null) {
      _qualificationController.text = state.selectedQualification!.name;
    } else if (profile.qualification != null) {
      _qualificationController.text = profile.qualification!;
    }
    if (profile.languages.isNotEmpty) {
      _languagesController.text = profile.languages.join(', ');
    }
    if (profile.skills.isNotEmpty) {
      _skillsController.text = profile.skills.join(', ');
    }
    if (profile.summary != null) {
      _previousExperienceController.text = profile.summary!;
    }
    if (profile.expectedSalary != null) {
      final parsed = ArabCurrencies.parseSalary(profile.expectedSalary);
      _expectedSalaryController.text = parsed.amount.isNotEmpty
          ? parsed.amount
          : profile.expectedSalary!;
      if (parsed.currency != null) {
        _selectedCurrency = parsed.currency!;
      }
    }
    if (state.selectedTargetCountries.isNotEmpty) {
      _targetCountriesController.text = state.selectedTargetCountries
          .map((c) => c.name)
          .join(', ');
    }

    _isDataPopulated = true;
  }

  void _showLogoutWarningSheet(BuildContext context) {
    showConfirmActionBottomSheet(
      context,
      icon: Icons.logout_rounded,
      iconBgColor: context.colors.secondaryContainer,
      iconColor: context.colors.primary,
      title: S.of(context).logoutConfirmTitle,
      message: S.of(context).jobSeekerLogoutConfirmMsg,
      cancelLabel: S.of(context).cancel,
      confirmLabel: S.of(context).logout,
      confirmColor: context.colors.primary,
      onConfirm: () async {
        showDialog<void>(
          context: context,
          barrierDismissible: false,
          builder: (_) => const Center(
            child: CircularProgressIndicator(color: AppColors.darkNavy),
          ),
        );

        await context.read<AuthBloc>().logout();

        if (context.mounted) {
          CustomSnackBar.showSuccess(
            context,
            message: S.of(context).logoutSuccess,
          );
          Navigator.of(context, rootNavigator: true).pop();
        }
        await Go.offAllNamed(NamedRoutes.userTypeSelection);
      },
    );
  }

  void _onContinuePressed(BuildContext context) {
    final cubit = context.read<JobSeekerProfileBloc>();
    if (!_isProfileComplete(cubit.state) ||
        cubit.state.isAnyDocumentUploading) {
      return;
    }

    // Cleanly sync current languages and skills from text fields
    final rawLangs = _languagesController.text
        .split(RegExp(r'[,،\n]'))
        .map((e) => e.trim())
        .where((e) => e.isNotEmpty)
        .toSet()
        .toList();
    cubit.setLanguages(rawLangs);

    final rawSkills = _skillsController.text
        .split(RegExp(r'[,،\n]'))
        .map((e) => e.trim())
        .where((e) => e.isNotEmpty)
        .toSet()
        .toList();
    cubit.setSkills(rawSkills);

    final isArabic = Localizations.localeOf(context).languageCode == 'ar';
    final expectedSalary = ArabCurrencies.formatSalary(
      amount: _expectedSalaryController.text,
      currency: _selectedCurrency,
      isArabic: isArabic,
    );

    unawaited(
      cubit.submitProfile(
        name: _nameController.text.isNotEmpty ? _nameController.text : null,
        qualificationId: cubit.state.selectedQualification?.id,
        qualification: _qualificationController.text.isNotEmpty
            ? _qualificationController.text
            : null,
        subSpecialization: _specializationController.text.isNotEmpty
            ? _specializationController.text
            : null,
        expectedSalary: expectedSalary,
        summary: _previousExperienceController.text.isNotEmpty
            ? _previousExperienceController.text
            : null,
      ),
    );
  }

  @override
  Widget build(
    BuildContext context,
  ) => BlocListener<AppBloc, AppState>(
    listenWhen: (previous, current) => previous.locale != current.locale,
    listener: (context, appState) {
      sl<GetJobSeekerLookupsUseCase>().invalidateCache();
      _isDataPopulated = false;
      unawaited(context.read<JobSeekerProfileBloc>().loadInitialData());
    },
    child: BlocConsumer<JobSeekerProfileBloc, JobSeekerProfileState>(
    buildWhen: (previous, current) =>
        previous.lookupsStatus != current.lookupsStatus ||
        previous.profileFetchStatus != current.profileFetchStatus ||
        previous.submitStatus != current.submitStatus ||
        previous.isAnyDocumentUploading != current.isAnyDocumentUploading ||
        previous.areAllDocumentsUploaded != current.areAllDocumentsUploaded ||
        previous.isPersonalPhotoUploaded != current.isPersonalPhotoUploaded ||
        previous.isIdentityDocumentUploaded !=
            current.isIdentityDocumentUploaded ||
        previous.isCvUploaded != current.isCvUploaded ||
        previous.isVideoUploaded != current.isVideoUploaded ||
        previous.selectedProfession != current.selectedProfession ||
        previous.selectedExperienceLevel != current.selectedExperienceLevel ||
        previous.selectedQualification != current.selectedQualification ||
        !identical(
          previous.selectedTargetCountries,
          current.selectedTargetCountries,
        ) ||
        !identical(previous.languages, current.languages) ||
        !identical(previous.skills, current.skills) ||
        previous.profileDetail != current.profileDetail,
    listenWhen: (previous, current) =>
        previous.profileFetchStatus != current.profileFetchStatus ||
        previous.submitStatus != current.submitStatus ||
        (previous.successMessage != current.successMessage &&
            current.successMessage != null) ||
        (previous.errorMessage != current.errorMessage &&
            current.errorMessage != null),
    listener: (context, state) {
      if (state.profileFetchStatus == LoadingStatus.success) {
        _populateProfileData(state);
      }

      if (state.submitStatus == SubmissionStatus.success) {
        unawaited(SessionManager.setJobSeekerProfileCompleted(true));
        CustomSnackBar.showSuccess(
          context,
          message:
              state.successMessage ?? S.of(context).profileSubmittedSuccess,
        );
        unawaited(Go.offAllNamed(NamedRoutes.requestStatus));
      } else if (state.submitStatus == SubmissionStatus.failure) {
        CustomSnackBar.showError(
          context,
          message: state.errorMessage ?? S.of(context).profileSubmitError,
        );
      } else if (state.successMessage != null) {
        CustomSnackBar.showSuccess(context, message: state.successMessage!);
      } else if (state.errorMessage != null &&
          state.submitStatus != SubmissionStatus.failure) {
        CustomSnackBar.showError(context, message: state.errorMessage!);
      }
    },
    builder: (context, state) {
      // ── Show spinner while loading ───────────────────────────────────────
      final isLoading =
          state.lookupsStatus == LoadingStatus.loading ||
          state.profileFetchStatus == LoadingStatus.loading;
      if (isLoading) {
        return const AppScaffold(
          safeTop: true,
          body: Center(child: AppProgressIndicator()),
        );
      }

      // ── Show error widget on network/server failure ──────────────────────
      final hasFailed =
          state.lookupsStatus == LoadingStatus.failure ||
          state.profileFetchStatus == LoadingStatus.failure;
      if (hasFailed) {
        return AppScaffold(
          safeTop: true,
          body: NetworkErrorWidget(
            onRetry: () =>
                context.read<JobSeekerProfileBloc>().loadInitialData(),
          ),
        );
      }

      return AppScaffold(
        safeTop: true,
        maxContentWidth: Responsive.formMaxWidth,
        backgroundColor: context.colors.surface,
        body: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.symmetric(vertical: AppPadding.pH12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const LanguageSwitcherButton(),
                  InkWell(
                    onTap: () => _showLogoutWarningSheet(context),
                    borderRadius: BorderRadius.circular(8),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: context.colors.onPrimary,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: context.colors.outline),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(
                            Icons.logout_rounded,
                            color: AppColors.darkNavy,
                            size: 18,
                          ),
                          6.szW,
                          Text(
                            S.of(context).logout,
                            style: context.textTheme.labelLarge,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),

              16.szH,
              Text(
                S.of(context).personalDocumentsTitle,
                style: context.textTheme.titleLarge,
              ),
              6.szH,
              Text(
                S.of(context).personalDocumentsSubtitle,
                style: context.textTheme.bodyLarge?.copyWith(color: context.colors.onSurfaceVariant, height: 1.5),
              ),
              24.szH,
              ProfessionalDataSection(
                professionController: _professionController,
                specializationController: _specializationController,
                experienceYearsController: _experienceYearsController,
                qualificationController: _qualificationController,
                languagesController: _languagesController,
                skillsController: _skillsController,
                previousExperienceController: _previousExperienceController,
                expectedSalaryController: _expectedSalaryController,
                selectedCurrency: _selectedCurrency,
                onCurrencySelected: (currency) {
                  setState(() => _selectedCurrency = currency);
                },
                targetCountriesController: _targetCountriesController,
              ),

              24.szH,
              const DocumentsUploadSection(),
              12.szH,
              const IntroVideoUploadCard(),
              24.szH,
              ListenableBuilder(
                listenable: Listenable.merge([
                  _professionController,
                  _specializationController,
                  _experienceYearsController,
                  _qualificationController,
                  _languagesController,
                  _skillsController,
                  _previousExperienceController,
                  _expectedSalaryController,
                  _targetCountriesController,
                ]),
                builder: (context, _) => ProfileCompletionGaugeCard(
                  completionPercentage: _calculateCompletionPercentage(state),
                  isLoading: state.submitStatus == SubmissionStatus.loading,
                  isEnabled: _isProfileComplete(state),
                  isUploading: state.isAnyDocumentUploading,
                  onContinuePressed: () => _onContinuePressed(context),
                ),
              ),

              24.szH,
            ],
          ),
        ),
      );
    },
    ),
  );
}
