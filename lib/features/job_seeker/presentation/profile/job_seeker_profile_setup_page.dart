import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:m_kemet/core/bloc/app_bloc.dart';
import 'package:m_kemet/core/bloc/app_state.dart';
import 'package:m_kemet/core/di/service_locator.dart';
import 'package:m_kemet/core/extensions/context_extension.dart';
import 'package:m_kemet/core/extensions/sized_box_helper.dart';
import 'package:m_kemet/core/navigation/named_routes.dart';
import 'package:m_kemet/core/navigation/navigator.dart';
import 'package:m_kemet/core/services/session_manager.dart';
import 'package:m_kemet/core/theme/app_sizes.dart';
import 'package:m_kemet/core/theme/responsive.dart';
import 'package:m_kemet/core/theme/status_bar_and_orientations_theme.dart';
import 'package:m_kemet/core/widgets/feedback/app_progress_indicator.dart';
import 'package:m_kemet/core/widgets/feedback/custom_snack_bar.dart';
import 'package:m_kemet/core/widgets/feedback/network_error_widget.dart';
import 'package:m_kemet/features/auth/presentation/shared/account_action_sheets.dart';
import 'package:m_kemet/features/auth/presentation/shared/bloc/auth_bloc.dart';
import 'package:m_kemet/features/job_seeker/domain/utils/arab_currencies.dart';
import 'package:m_kemet/features/job_seeker/presentation/profile/bloc/job_seeker_profile_bloc.dart';
import 'package:m_kemet/features/job_seeker/presentation/profile/bloc/job_seeker_profile_event.dart';
import 'package:m_kemet/features/job_seeker/presentation/profile/bloc/job_seeker_profile_state.dart';
import 'package:m_kemet/features/job_seeker/presentation/profile/widgets/documents_upload_section.dart';
import 'package:m_kemet/features/job_seeker/presentation/profile/widgets/intro_video_upload_card.dart';
import 'package:m_kemet/features/job_seeker/presentation/profile/widgets/professional_data_section.dart';
import 'package:m_kemet/features/job_seeker/presentation/profile/widgets/profile_completion_gauge_card.dart';
import 'package:m_kemet/features/job_seeker/presentation/profile/widgets/profile_setup_header.dart';
import 'package:m_kemet/features/job_seeker/presentation/shared/job_seeker_l10n_mapper.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:material_ui/material_ui.dart';

class JobSeekerProfileSetupPage extends StatelessWidget {
  const JobSeekerProfileSetupPage({super.key});

  @override
  Widget build(BuildContext context) {
    final profileBloc = sl<JobSeekerProfileBloc>()
      ..add(const JobSeekerProfileEvent.initialLoadRequested());

    return MultiBlocProvider(
      providers: [
        BlocProvider<JobSeekerProfileBloc>.value(value: profileBloc),
        BlocProvider(create: (_) => sl<AuthBloc>()),
      ],
      child: const _JobSeekerProfileSetupFormHost(),
    );
  }
}

/// Small stateful form host solely to own text controllers and currency state,
/// hydrating from the bloc only when [JobSeekerProfileState.hydrationVersion]
/// advances (initial load or locale change).
class _JobSeekerProfileSetupFormHost extends StatefulWidget {
  const _JobSeekerProfileSetupFormHost();

  @override
  State<_JobSeekerProfileSetupFormHost> createState() =>
      _JobSeekerProfileSetupFormHostState();
}

class _JobSeekerProfileSetupFormHostState
    extends State<_JobSeekerProfileSetupFormHost> {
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
  int _lastHydrationVersion = -1;

  late final Listenable _formListenable = Listenable.merge([
    _professionController,
    _specializationController,
    _experienceYearsController,
    _qualificationController,
    _languagesController,
    _skillsController,
    _previousExperienceController,
    _expectedSalaryController,
    _targetCountriesController,
  ]);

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

  double _completionFor(JobSeekerProfileState state) =>
      state.computeCompletionPercentage(
        professionText: _professionController.text,
        specializationText: _specializationController.text,
        experienceText: _experienceYearsController.text,
        qualificationText: _qualificationController.text,
        languagesText: _languagesController.text,
        skillsText: _skillsController.text,
        salaryText: _expectedSalaryController.text,
        summaryText: _previousExperienceController.text,
        targetCountriesText: _targetCountriesController.text,
      );

  bool _isCompleteFor(JobSeekerProfileState state) =>
      state.isProfileCompleteForForm(
        professionText: _professionController.text,
        specializationText: _specializationController.text,
        experienceText: _experienceYearsController.text,
        qualificationText: _qualificationController.text,
        languagesText: _languagesController.text,
        skillsText: _skillsController.text,
        salaryText: _expectedSalaryController.text,
        summaryText: _previousExperienceController.text,
        targetCountriesText: _targetCountriesController.text,
      );

  void _populateProfileData(JobSeekerProfileState state) {
    if (state.hydrationVersion == _lastHydrationVersion) return;
    _lastHydrationVersion = state.hydrationVersion;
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
  }

  List<String> _splitTags(String raw) => raw
      .split(RegExp(r'[,،\n]'))
      .map((e) => e.trim())
      .where((e) => e.isNotEmpty)
      .toSet()
      .toList();

  void _onContinuePressed(BuildContext context) {
    final bloc = context.read<JobSeekerProfileBloc>();
    if (!_isCompleteFor(bloc.state) || bloc.state.isAnyDocumentUploading) {
      return;
    }

    bloc
      ..add(
        JobSeekerProfileEvent.languagesChanged(
          _splitTags(_languagesController.text),
        ),
      )
      ..add(
        JobSeekerProfileEvent.skillsChanged(_splitTags(_skillsController.text)),
      );

    final isArabic = Localizations.localeOf(context).languageCode == 'ar';
    final expectedSalary = ArabCurrencies.formatSalary(
      amount: _expectedSalaryController.text,
      currency: _selectedCurrency,
      isArabic: isArabic,
    );

    bloc.add(
      JobSeekerProfileEvent.submitRequested(
        name: _nameController.text.isNotEmpty ? _nameController.text : null,
        qualificationId: bloc.state.selectedQualification?.id,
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

  void _showLogoutWarningSheet(BuildContext context) {
    showLogoutConfirmationSheet(
      context,
      message: S.of(context).jobSeekerLogoutConfirmMsg,
    );
  }

  @override
  Widget build(BuildContext context) => BlocListener<AppBloc, AppState>(
    listenWhen: (previous, current) => previous.locale != current.locale,
    listener: (context, _) {
      context.read<JobSeekerProfileBloc>().add(
        const JobSeekerProfileEvent.localeChanged(),
      );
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
          previous.hydrationVersion != current.hydrationVersion ||
          previous.submitStatus != current.submitStatus ||
          previous.feedbackVersion != current.feedbackVersion,
      listener: (context, state) {
        if (state.profileFetchStatus == LoadingStatus.success &&
            state.hydrationVersion != _lastHydrationVersion) {
          _populateProfileData(state);
        }

        if (state.submitStatus == SubmissionStatus.success) {
          unawaited(SessionManager.setJobSeekerProfileCompleted(true));
          CustomSnackBar.showSuccess(
            context,
            message:
                state.feedback?.toLocalizedMessage(context) ??
                S.of(context).profileSubmittedSuccess,
          );
          unawaited(Go.offAllNamed(NamedRoutes.requestStatus));
        } else if (state.submitStatus == SubmissionStatus.failure) {
          CustomSnackBar.showError(
            context,
            message:
                state.failure?.toLocalizedMessage(context) ??
                S.of(context).profileSubmitError,
          );
        } else if (state.feedback != null) {
          CustomSnackBar.showSuccess(
            context,
            message: state.feedback!.toLocalizedMessage(context),
          );
        } else if (state.failure != null &&
            state.submitStatus != SubmissionStatus.failure) {
          CustomSnackBar.showError(
            context,
            message: state.failure!.toLocalizedMessage(context),
          );
        }
      },
      builder: (context, state) {
        final isLoading =
            state.lookupsStatus == LoadingStatus.loading ||
            state.profileFetchStatus == LoadingStatus.loading;
        if (isLoading) {
          return const _ProfileSetupScaffold(
            maxWidth: Responsive.contentMaxWidth,
            child: Center(child: AppProgressIndicator()),
          );
        }

        final hasFailed =
            state.lookupsStatus == LoadingStatus.failure ||
            state.profileFetchStatus == LoadingStatus.failure;
        if (hasFailed) {
          return _ProfileSetupScaffold(
            maxWidth: Responsive.contentMaxWidth,
            child: NetworkErrorWidget(
              onRetry: () => context.read<JobSeekerProfileBloc>().add(
                const JobSeekerProfileEvent.initialLoadRequested(),
              ),
            ),
          );
        }

        return _ProfileSetupScaffold(
          maxWidth: Responsive.formMaxWidth,
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.symmetric(vertical: AppPadding.pH12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ProfileSetupHeader(
                  onLogoutTap: () => _showLogoutWarningSheet(context),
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
                  onCurrencySelected: (currency) =>
                      setState(() => _selectedCurrency = currency),
                  targetCountriesController: _targetCountriesController,
                ),
                24.szH,
                const DocumentsUploadSection(),
                12.szH,
                const IntroVideoUploadCard(),
                24.szH,
                ListenableBuilder(
                  listenable: _formListenable,
                  builder: (context, _) => ProfileCompletionGaugeCard(
                    completionPercentage: _completionFor(state),
                    isLoading: state.submitStatus == SubmissionStatus.loading,
                    isEnabled: _isCompleteFor(state),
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

class _ProfileSetupScaffold extends StatelessWidget {
  final double maxWidth;
  final Widget child;

  const _ProfileSetupScaffold({
    required this.maxWidth,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    final horizontalPadding = Responsive.contentHorizontalPadding(
      MediaQuery.sizeOf(context).width,
      maxWidth: maxWidth,
    );
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: AppStatusBarAndOrientationsTheme.systemUiOverlayStyle,
      child: Scaffold(
        backgroundColor: context.colors.surface,
        body: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: horizontalPadding,
              vertical: 12,
            ),
            child: child,
          ),
        ),
      ),
    );
  }
}
