import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:m_kemet/src/features/job_seeker/domain/entities/candidate_document_entity.dart';

part 'candidate_profile_detail_entity.freezed.dart';

@freezed
abstract class CandidateProfileDetailEntity
    with _$CandidateProfileDetailEntity {
  const CandidateProfileDetailEntity._();

  const factory CandidateProfileDetailEntity({
    int? id,
    String? name,
    String? email,
    String? phone,
    String? birthDate,
    int? genderId,
    int? currentCountryId,
    int? qualificationId,
    String? qualification,
    String? subSpecialization,
    int? experienceYears,
    int? experienceLevelId,
    String? expectedSalary,
    bool? willingToTravel,
    @Default(<String>[]) List<String> languages,
    @Default(<String>[]) List<String> skills,
    String? summary,
    int? professionId,
    @Default(<int>[]) List<int> targetCountryIds,
    @Default(<CandidateDocumentEntity>[])
    List<CandidateDocumentEntity> documents,
    String? videoUrl,
    num? completionPercentage,
    String? status,
    bool? canApply,
    String? rejectionReason,
  }) = _CandidateProfileDetailEntity;

  /// True if candidate's application was rejected by admin.
  bool get isRejected => status?.toLowerCase().trim() == 'rejected';

  /// True if candidate's application was approved by admin.
  bool get isApproved => status?.toLowerCase().trim() == 'approved';

  /// True if the candidate is eligible to apply to companies.
  bool get isEligibleToApply => (canApply ?? false) || isApproved;

  /// True if the candidate has actually submitted the profile form request.
  /// When a candidate registers, their DB record has status='pending' but no profession,
  /// salary, specialization, or summary. They only count as submitted once the form
  /// request has actually been sent to the server.
  bool get isFormSubmitted {
    if (isApproved) return true;
    if (isRejected) return true;

    // A candidate has submitted the form ONLY if the complete form request was sent to the server.
    // The form request submits profession, expected salary, summary, and documents together.
    // Simply uploading a document or having an initial registration record does NOT count.
    final hasCompletedForm =
        professionId != null &&
        (expectedSalary != null && expectedSalary!.trim().isNotEmpty) &&
        (summary != null && summary!.trim().isNotEmpty) &&
        documents.isNotEmpty;

    return hasCompletedForm;
  }

  /// Returns true only if the candidate has actually submitted the form.
  bool get hasCompletedOrSubmittedProfile => isFormSubmitted;
}
