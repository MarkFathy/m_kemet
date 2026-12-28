import 'dart:async';

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:m_kemet/features/job_seeker/domain/entities/lookups/experience_level_entity.dart';
import 'package:m_kemet/features/job_seeker/domain/entities/lookups/qualification_entity.dart';
import 'package:m_kemet/features/job_seeker/presentation/profile/bloc/job_seeker_profile_state.dart';
import 'package:m_kemet/shared/domain/entities/country_entity.dart';
import 'package:m_kemet/shared/domain/entities/profession_entity.dart';

part 'job_seeker_profile_event.freezed.dart';

@freezed
sealed class JobSeekerProfileEvent with _$JobSeekerProfileEvent {
  const factory JobSeekerProfileEvent.initialLoadRequested({
    Completer<void>? completion,
  }) = LoadInitialDataRequested;

  const factory JobSeekerProfileEvent.refreshRequested({
    Completer<void>? completion,
    @Default(false) bool force,
  }) = RefreshProfileRequested;

  const factory JobSeekerProfileEvent.localeChanged({
    Completer<void>? completion,
  }) = ProfileLocaleChanged;

  const factory JobSeekerProfileEvent.connectivityRestored() =
      ProfileConnectivityRestored;

  const factory JobSeekerProfileEvent.notificationTriggered() =
      ProfileNotificationTriggered;

  const factory JobSeekerProfileEvent.identityDocumentChoiceSelected(
    IdentityDocumentChoice choice,
  ) = IdentityDocumentChoiceSelected;

  const factory JobSeekerProfileEvent.professionSelected(
    ProfessionEntity? profession,
  ) = ProfessionSelected;

  const factory JobSeekerProfileEvent.experienceLevelSelected(
    ExperienceLevelEntity? expLevel,
  ) = ExperienceLevelSelected;

  const factory JobSeekerProfileEvent.qualificationSelected(
    QualificationEntity? qualification,
  ) = QualificationSelected;

  const factory JobSeekerProfileEvent.currentCountrySelected(
    CountryEntity? country,
  ) = CurrentCountrySelected;

  const factory JobSeekerProfileEvent.targetCountryToggled(
    CountryEntity country,
  ) = TargetCountryToggled;

  const factory JobSeekerProfileEvent.languagesChanged(List<String> languages) =
      LanguagesChanged;

  const factory JobSeekerProfileEvent.skillsChanged(List<String> skills) =
      SkillsChanged;

  const factory JobSeekerProfileEvent.documentUploadRequested({
    required CandidateDocumentSlot slot,
    required String filePath,
    Completer<void>? completion,
  }) = DocumentUploadRequested;

  const factory JobSeekerProfileEvent.passportUploadingStarted() =
      PassportUploadingStarted;

  const factory JobSeekerProfileEvent.passportStatusResetRequested() =
      PassportStatusResetRequested;

  const factory JobSeekerProfileEvent.introVideoUploadRequested({
    required String filePath,
    int? durationSeconds,
    Completer<void>? completion,
  }) = IntroVideoUploadRequested;

  const factory JobSeekerProfileEvent.submitRequested({
    String? name,
    String? birthDate,
    int? qualificationId,
    String? qualification,
    String? subSpecialization,
    int? experienceYears,
    String? expectedSalary,
    String? summary,
    Completer<void>? completion,
  }) = ProfileSubmitRequested;

  const factory JobSeekerProfileEvent.sessionReset() = ProfileSessionReset;

  const factory JobSeekerProfileEvent.feedbackCleared() =
      ProfileFeedbackCleared;
}
