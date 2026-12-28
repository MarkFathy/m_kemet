import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:m_kemet/features/job_seeker/domain/entities/lookups/experience_level_entity.dart';
import 'package:m_kemet/features/job_seeker/domain/entities/lookups/qualification_entity.dart';
import 'package:m_kemet/features/job_seeker/domain/entities/profile/candidate_document_entity.dart';
import 'package:m_kemet/features/job_seeker/domain/entities/profile/candidate_profile_detail_entity.dart';
import 'package:m_kemet/features/job_seeker/domain/entities/shared/job_seeker_failure.dart';
import 'package:m_kemet/shared/domain/entities/country_entity.dart';
import 'package:m_kemet/shared/domain/entities/profession_entity.dart';

part 'job_seeker_profile_state.freezed.dart';

enum DocumentUploadStatus { initial, uploading, success, failure }

enum SubmissionStatus { initial, loading, success, failure }

enum LoadingStatus { initial, loading, success, failure }

enum IdentityDocumentChoice { nationalId, passport, both }

enum CandidateDocumentSlot {
  personalPhoto('personal_photo'),
  nationalId('national_id'),
  passport('passport'),
  cv('cv'),
  video('video');

  final String apiType;

  const CandidateDocumentSlot(this.apiType);
}

enum ProfileFeedback {
  personalPhotoUploaded,
  nationalIdUploaded,
  passportUploaded,
  cvUploaded,
  videoUploaded,
  profileSubmitted,
  waitMediaUpload,
}

@freezed
abstract class JobSeekerProfileState with _$JobSeekerProfileState {
  const JobSeekerProfileState._();

  const factory JobSeekerProfileState({
    // Page load statuses
    @Default(LoadingStatus.initial) LoadingStatus lookupsStatus,
    @Default(LoadingStatus.initial) LoadingStatus profileFetchStatus,
    @Default(SubmissionStatus.initial) SubmissionStatus submitStatus,

    // Incremented ONLY on initial/locale hydration, never on typing/refresh/uploads.
    @Default(0) int hydrationVersion,

    // Identity Document Preference
    @Default(IdentityDocumentChoice.nationalId)
    IdentityDocumentChoice identityDocumentChoice,

    // Lookups lists
    @Default(<ProfessionEntity>[]) List<ProfessionEntity> professions,
    @Default(<ExperienceLevelEntity>[])
    List<ExperienceLevelEntity> experienceLevels,
    @Default(<QualificationEntity>[]) List<QualificationEntity> qualifications,
    @Default(<CountryEntity>[]) List<CountryEntity> countries,

    // Selected values in form
    ProfessionEntity? selectedProfession,
    ExperienceLevelEntity? selectedExperienceLevel,
    QualificationEntity? selectedQualification,
    CountryEntity? selectedCurrentCountry,
    @Default(<CountryEntity>[]) List<CountryEntity> selectedTargetCountries,
    @Default(<String>[]) List<String> languages,
    @Default(<String>[]) List<String> skills,

    // Document Uploads
    @Default(DocumentUploadStatus.initial)
    DocumentUploadStatus personalPhotoStatus,
    @Default(DocumentUploadStatus.initial)
    DocumentUploadStatus nationalIdStatus,
    @Default(DocumentUploadStatus.initial) DocumentUploadStatus passportStatus,
    @Default(DocumentUploadStatus.initial) DocumentUploadStatus cvStatus,
    @Default(DocumentUploadStatus.initial) DocumentUploadStatus videoStatus,
    @Default(0.0) double videoUploadProgress,

    CandidateDocumentEntity? uploadedPersonalPhoto,
    CandidateDocumentEntity? uploadedNationalId,
    CandidateDocumentEntity? uploadedPassport,
    CandidateDocumentEntity? uploadedCv,
    CandidateDocumentEntity? uploadedVideo,

    String? localPersonalPhotoPath,
    String? localNationalIdPath,
    String? localPassportPath,
    String? localCvPath,
    String? localVideoPath,

    // Fetched profile details
    CandidateProfileDetailEntity? profileDetail,

    // Typed feedback / failure (mapped to S.of(context) in presentation)
    JobSeekerFailure? failure,
    ProfileFeedback? feedback,
    @Default(0) int feedbackVersion,
  }) = _JobSeekerProfileState;

  bool get isPersonalPhotoUploaded =>
      uploadedPersonalPhoto != null &&
      personalPhotoStatus != DocumentUploadStatus.uploading &&
      personalPhotoStatus != DocumentUploadStatus.failure;

  bool get isNationalIdUploaded =>
      uploadedNationalId != null &&
      nationalIdStatus != DocumentUploadStatus.uploading &&
      nationalIdStatus != DocumentUploadStatus.failure;

  bool get isPassportUploaded =>
      uploadedPassport != null &&
      passportStatus != DocumentUploadStatus.uploading &&
      passportStatus != DocumentUploadStatus.failure;

  bool get isCvUploaded =>
      uploadedCv != null &&
      cvStatus != DocumentUploadStatus.uploading &&
      cvStatus != DocumentUploadStatus.failure;

  bool get isVideoUploaded =>
      ((uploadedVideo != null) ||
          (profileDetail?.videoUrl != null &&
              profileDetail!.videoUrl!.isNotEmpty)) &&
      videoStatus != DocumentUploadStatus.uploading &&
      videoStatus != DocumentUploadStatus.failure;

  bool get isIdentityDocumentUploaded =>
      isNationalIdUploaded || isPassportUploaded;

  bool get isAnyDocumentUploading =>
      personalPhotoStatus == DocumentUploadStatus.uploading ||
      nationalIdStatus == DocumentUploadStatus.uploading ||
      passportStatus == DocumentUploadStatus.uploading ||
      cvStatus == DocumentUploadStatus.uploading ||
      videoStatus == DocumentUploadStatus.uploading;

  bool get areAllDocumentsUploaded =>
      isPersonalPhotoUploaded &&
      isIdentityDocumentUploaded &&
      isCvUploaded &&
      isVideoUploaded &&
      !isAnyDocumentUploading;

  /// Canonical 13-item completion percentage (4 media/docs + 9 professional fields).
  double computeCompletionPercentage({
    String specializationText = '',
    String salaryText = '',
    String summaryText = '',
    String professionText = '',
    String experienceText = '',
    String qualificationText = '',
    String languagesText = '',
    String skillsText = '',
    String targetCountriesText = '',
  }) {
    const total = 13;
    var earned = 0;

    if (isPersonalPhotoUploaded) earned++;
    if (isIdentityDocumentUploaded) earned++;
    if (isCvUploaded) earned++;
    if (isVideoUploaded) earned++;

    if (selectedProfession != null || professionText.trim().isNotEmpty) {
      earned++;
    }
    if (specializationText.trim().isNotEmpty) earned++;
    if (selectedExperienceLevel != null || experienceText.trim().isNotEmpty) {
      earned++;
    }
    if (selectedQualification != null || qualificationText.trim().isNotEmpty) {
      earned++;
    }
    if (languages.isNotEmpty || languagesText.trim().isNotEmpty) earned++;
    if (skills.isNotEmpty || skillsText.trim().isNotEmpty) earned++;
    if (salaryText.trim().isNotEmpty) earned++;
    if (summaryText.trim().isNotEmpty) earned++;
    if (selectedTargetCountries.isNotEmpty ||
        targetCountriesText.trim().isNotEmpty) {
      earned++;
    }

    return (earned / total).clamp(0.0, 1.0);
  }

  bool isProfileCompleteForForm({
    String specializationText = '',
    String salaryText = '',
    String summaryText = '',
    String professionText = '',
    String experienceText = '',
    String qualificationText = '',
    String languagesText = '',
    String skillsText = '',
    String targetCountriesText = '',
  }) {
    if (isAnyDocumentUploading || !areAllDocumentsUploaded) return false;
    return computeCompletionPercentage(
          specializationText: specializationText,
          salaryText: salaryText,
          summaryText: summaryText,
          professionText: professionText,
          experienceText: experienceText,
          qualificationText: qualificationText,
          languagesText: languagesText,
          skillsText: skillsText,
          targetCountriesText: targetCountriesText,
        ) >=
        1.0;
  }

  double get completionPercentage => computeCompletionPercentage(
    specializationText: profileDetail?.subSpecialization ?? '',
    salaryText: profileDetail?.expectedSalary ?? '',
    summaryText: profileDetail?.summary ?? '',
  );
}
