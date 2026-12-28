import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:m_kemet/features/company/domain/entities/shared/company_failure.dart';
import 'package:m_kemet/shared/domain/entities/candidate_entity.dart';

part 'candidate_detail_state.freezed.dart';

enum CandidateDetailStatus { initial, loading, success, failure }

@freezed
abstract class CandidateDetailState with _$CandidateDetailState {
  const factory CandidateDetailState({
    required CandidateEntity candidate,
    @Default(CandidateDetailStatus.initial) CandidateDetailStatus status,
    CompanyFailure? failure,
    @Default(false) bool isContactRequestSent,
    @Default(false) bool isSendingContactRequest,
    String? contactRequestMessage,
    String? contactRequestStatusLabel,
  }) = _CandidateDetailState;
}
