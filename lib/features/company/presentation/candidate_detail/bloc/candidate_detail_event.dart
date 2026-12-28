import 'package:freezed_annotation/freezed_annotation.dart';

part 'candidate_detail_event.freezed.dart';

@freezed
sealed class CandidateDetailEvent with _$CandidateDetailEvent {
  const factory CandidateDetailEvent.fetchRequested() =
      CandidateDetailFetchRequested;

  const factory CandidateDetailEvent.contactRequestSent() =
      CandidateDetailContactRequestSent;

  const factory CandidateDetailEvent.bookmarkToggled() =
      CandidateDetailBookmarkToggled;

  const factory CandidateDetailEvent.bookmarkSynced(bool isSaved) =
      CandidateDetailBookmarkSynced;
}
