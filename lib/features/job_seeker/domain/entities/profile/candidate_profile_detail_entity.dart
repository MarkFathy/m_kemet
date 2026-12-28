import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:m_kemet/features/job_seeker/domain/entities/contact_requests/request_approval_status.dart';
import 'package:m_kemet/features/job_seeker/domain/entities/profile/candidate_document_entity.dart';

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

  RequestApprovalStatus get approvalStatus =>
      RequestApprovalStatus.fromApiValue(status);

  /// True if candidate's application was rejected by admin.
  bool get isRejected => approvalStatus == RequestApprovalStatus.rejected;

  /// True if candidate's application was approved by admin.
  bool get isApproved => approvalStatus == RequestApprovalStatus.approved;

  /// True if the candidate is eligible to apply to companies.
  bool get isEligibleToApply => (canApply ?? false) || isApproved;

  List<CandidateDocumentEntity> get rejectedDocuments => documents
      .where(
        (d) =>
            !d.isApproved &&
            d.rejectionReason != null &&
            d.rejectionReason!.trim().isNotEmpty,
      )
      .toList();

  /// True if the candidate has actually submitted the profile form request.
  bool get isFormSubmitted {
    if (isApproved) return true;
    if (isRejected) return true;

    return professionId != null &&
        (expectedSalary != null && expectedSalary!.trim().isNotEmpty) &&
        (summary != null && summary!.trim().isNotEmpty) &&
        documents.isNotEmpty;
  }

  bool get hasCompletedOrSubmittedProfile => isFormSubmitted;
}
