import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:m_kemet/src/features/auth/domain/entities/country_entity.dart';
import 'package:m_kemet/src/features/auth/domain/entities/gender_entity.dart';
import 'package:m_kemet/src/features/job_seeker/domain/entities/candidate_document_entity.dart';
import 'package:m_kemet/src/features/job_seeker/domain/entities/candidate_profile_detail_entity.dart';
import 'package:m_kemet/src/features/job_seeker/domain/entities/experience_level_entity.dart';
import 'package:m_kemet/src/features/job_seeker/domain/entities/profession_entity.dart';
import 'package:m_kemet/src/features/job_seeker/domain/entities/qualification_entity.dart';

part 'job_seeker_profile_state.freezed.dart';

enum DocumentUploadStatus { initial, uploading, success, failure }

enum SubmissionStatus { initial, loading, success, failure }

enum LoadingStatus { initial, loading, success, failure }

enum IdentityDocumentChoice { nationalId, passport, both }

@freezed
abstract class JobSeekerProfileState with _$JobSeekerProfileState {
  const JobSeekerProfileState._();

  const factory JobSeekerProfileState({
    // Page load statuses
    @Default(LoadingStatus.initial) LoadingStatus lookupsStatus,
    @Default(LoadingStatus.initial) LoadingStatus profileFetchStatus,
    @Default(SubmissionStatus.initial) SubmissionStatus submitStatus,

    // Identity Document Preference
    @Default(IdentityDocumentChoice.nationalId)
    IdentityDocumentChoice identityDocumentChoice,

    // Lookups lists
    @Default(<ProfessionEntity>[]) List<ProfessionEntity> professions,
    @Default(<ExperienceLevelEntity>[])
    List<ExperienceLevelEntity> experienceLevels,
    @Default(<QualificationEntity>[]) List<QualificationEntity> qualifications,
    @Default(<CountryEntity>[]) List<CountryEntity> countries,
    @Default(<GenderEntity>[]) List<GenderEntity> genders,

    // Selected values in form
    ProfessionEntity? selectedProfession,
    ExperienceLevelEntity? selectedExperienceLevel,
    QualificationEntity? selectedQualification,
    CountryEntity? selectedCurrentCountry,
    GenderEntity? selectedGender,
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

    // Feedback / Error
    String? errorMessage,
    String? successMessage,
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

  double get completionPercentage {
    var totalPoints = 0;
    var earnedPoints = 0;

    // Professional data fields (worth 6 points)
    totalPoints += 6;
    if (selectedProfession != null) earnedPoints++;
    if (selectedExperienceLevel != null) earnedPoints++;
    if (selectedQualification != null) earnedPoints++;
    if (languages.isNotEmpty) earnedPoints++;
    if (skills.isNotEmpty) earnedPoints++;
    if (selectedTargetCountries.isNotEmpty) earnedPoints++;

    // Document uploads (worth 4 points: photo, identity doc, cv, video)
    totalPoints += 4;
    if (isPersonalPhotoUploaded) earnedPoints++;
    if (isIdentityDocumentUploaded) earnedPoints++;
    if (isCvUploaded) earnedPoints++;
    if (isVideoUploaded) earnedPoints++;

    return totalPoints == 0
        ? 0.0
        : (earnedPoints / totalPoints).clamp(0.0, 1.0);
  }
}
