import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:m_kemet/src/features/company/domain/entities/candidate_entity.dart';

part 'candidate_detail_state.freezed.dart';

enum CandidateDetailStatus { initial, loading, success, failure }

@freezed
abstract class CandidateDetailState with _$CandidateDetailState {
  const factory CandidateDetailState({
    required CandidateEntity candidate,
    @Default(CandidateDetailStatus.initial) CandidateDetailStatus status,
    String? errorMessage,
    @Default(false) bool isContactRequestSent,
    @Default(false) bool isSendingContactRequest,
    String? contactRequestMessage,
    String? contactRequestStatusLabel,
  }) = _CandidateDetailState;
}
