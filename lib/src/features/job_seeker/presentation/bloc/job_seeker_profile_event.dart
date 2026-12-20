import 'dart:async';
import 'dart:io';

import 'package:m_kemet/src/features/auth/domain/entities/country_entity.dart';
import 'package:m_kemet/src/features/auth/domain/entities/gender_entity.dart';
import 'package:m_kemet/src/features/job_seeker/domain/entities/experience_level_entity.dart';
import 'package:m_kemet/src/features/job_seeker/domain/entities/profession_entity.dart';
import 'package:m_kemet/src/features/job_seeker/domain/entities/qualification_entity.dart';
import 'package:m_kemet/src/features/job_seeker/presentation/bloc/job_seeker_profile_state.dart';

sealed class JobSeekerProfileEvent {
  const JobSeekerProfileEvent();
}

class LoadInitialDataRequested extends JobSeekerProfileEvent {
  final Completer<void>? completion;

  const LoadInitialDataRequested({this.completion});
}

class RefreshProfileRequested extends JobSeekerProfileEvent {
  final Completer<void>? completion;

  const RefreshProfileRequested({this.completion});
}

class IdentityDocumentChoiceSelected extends JobSeekerProfileEvent {
  final IdentityDocumentChoice choice;

  const IdentityDocumentChoiceSelected(this.choice);
}

class ProfessionSelected extends JobSeekerProfileEvent {
  final ProfessionEntity? profession;

  const ProfessionSelected(this.profession);
}

class ExperienceLevelSelected extends JobSeekerProfileEvent {
  final ExperienceLevelEntity? expLevel;

  const ExperienceLevelSelected(this.expLevel);
}

class QualificationSelected extends JobSeekerProfileEvent {
  final QualificationEntity? qualification;

  const QualificationSelected(this.qualification);
}

class CurrentCountrySelected extends JobSeekerProfileEvent {
  final CountryEntity? country;

  const CurrentCountrySelected(this.country);
}

class GenderSelected extends JobSeekerProfileEvent {
  final GenderEntity? gender;

  const GenderSelected(this.gender);
}

class TargetCountryToggled extends JobSeekerProfileEvent {
  final CountryEntity country;

  const TargetCountryToggled(this.country);
}

class LanguagesChanged extends JobSeekerProfileEvent {
  final List<String> languages;

  const LanguagesChanged(this.languages);
}

class SkillsChanged extends JobSeekerProfileEvent {
  final List<String> skills;

  const SkillsChanged(this.skills);
}

class PersonalPhotoUploadRequested extends JobSeekerProfileEvent {
  final File file;
  final Completer<void>? completion;

  const PersonalPhotoUploadRequested(this.file, {this.completion});
}

class NationalIdUploadRequested extends JobSeekerProfileEvent {
  final File file;
  final Completer<void>? completion;

  const NationalIdUploadRequested(this.file, {this.completion});
}

class PassportUploadingStarted extends JobSeekerProfileEvent {
  const PassportUploadingStarted();
}

class PassportStatusResetRequested extends JobSeekerProfileEvent {
  const PassportStatusResetRequested();
}

class PassportUploadRequested extends JobSeekerProfileEvent {
  final File file;
  final Completer<void>? completion;

  const PassportUploadRequested(this.file, {this.completion});
}

class CvUploadRequested extends JobSeekerProfileEvent {
  final File file;
  final Completer<void>? completion;

  const CvUploadRequested(this.file, {this.completion});
}

class IntroVideoUploadRequested extends JobSeekerProfileEvent {
  final File file;
  final int? durationSeconds;
  final Completer<void>? completion;

  const IntroVideoUploadRequested(
    this.file, {
    this.durationSeconds,
    this.completion,
  });
}

class ProfileSubmitRequested extends JobSeekerProfileEvent {
  final String? name;
  final String? birthDate;
  final int? qualificationId;
  final String? qualification;
  final String? subSpecialization;
  final int? experienceYears;
  final String? expectedSalary;
  final String? summary;
  final Completer<void>? completion;

  const ProfileSubmitRequested({
    this.name,
    this.birthDate,
    this.qualificationId,
    this.qualification,
    this.subSpecialization,
    this.experienceYears,
    this.expectedSalary,
    this.summary,
    this.completion,
  });
}
