import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:m_kemet/features/job_seeker/domain/entities/contact_requests/request_approval_status.dart';
import 'package:m_kemet/features/job_seeker/domain/entities/profile/candidate_document_entity.dart';
import 'package:m_kemet/features/job_seeker/domain/entities/shared/job_seeker_failure.dart';

part 'request_status_state.freezed.dart';

enum RequestStatusLoadStatus { initial, loading, success, failure }

@freezed
abstract class RequestStatusState with _$RequestStatusState {
  const factory RequestStatusState({
    @Default(RequestStatusLoadStatus.initial) RequestStatusLoadStatus status,
    @Default(RequestApprovalStatus.pending)
    RequestApprovalStatus approvalStatus,
    int? requestId,
    @Default(<CandidateDocumentEntity>[])
    List<CandidateDocumentEntity> documents,
    JobSeekerFailure? failure,
    @Default(false) bool shouldNavigateToSetup,
  }) = _RequestStatusState;
}
