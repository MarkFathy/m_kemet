import 'dart:async';

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:m_kemet/features/candidate_search/domain/entities/search/candidate_search_filter_entity.dart';

part 'candidate_search_event.freezed.dart';

@freezed
sealed class CandidateSearchEvent with _$CandidateSearchEvent {
  const factory CandidateSearchEvent.fetchRequested({
    @Default(false) bool isRefresh,
    @Default(false) bool refreshLookups,
    Completer<void>? completion,
  }) = FetchRequested;

  const factory CandidateSearchEvent.loadMoreRequested() = LoadMoreRequested;

  const factory CandidateSearchEvent.queryChanged(String query) = QueryChanged;

  const factory CandidateSearchEvent.filterApplied(
    CandidateSearchFilterEntity filter,
  ) = FilterApplied;

  const factory CandidateSearchEvent.filterReset() = FilterReset;

  const factory CandidateSearchEvent.bookmarkToggled(String candidateId) =
      BookmarkToggled;

  const factory CandidateSearchEvent.bookmarkSynced({
    required String candidateId,
    required bool isSaved,
  }) = BookmarkSynced;

  const factory CandidateSearchEvent.bookmarksSynced(
    Set<String> bookmarkedIds,
  ) = BookmarksSynced;
}
