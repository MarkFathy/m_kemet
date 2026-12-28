import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:m_kemet/features/job_seeker/domain/entities/contact_requests/request_approval_status.dart';

part 'contact_request_entity.freezed.dart';

@freezed
abstract class ContactRequestEntity with _$ContactRequestEntity {
  const ContactRequestEntity._();

  const factory ContactRequestEntity({
    required int id,
    int? employerId,
    String? employerName,
    String? employerLogo,
    String? message,
    String? status,
    String? statusLabel,
    String? profession,
    String? createdAt,
    String? initiatedBy,
  }) = _ContactRequestEntity;

  RequestApprovalStatus get approvalStatus =>
      RequestApprovalStatus.fromApiValue(status);

  bool get isInitiatedByCandidate => initiatedBy == 'candidate';
}
