import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:m_kemet/src/features/company/domain/entities/candidate_entity.dart';

part 'bookmarks_state.freezed.dart';

enum BookmarksStatus { initial, loading, success, failure }

@freezed
abstract class BookmarksState with _$BookmarksState {
  const BookmarksState._();

  const factory BookmarksState({
    @Default(BookmarksStatus.initial) BookmarksStatus status,
    @Default(<CandidateEntity>[]) List<CandidateEntity> bookmarkedCandidates,
    @Default(<String>{}) Set<String> bookmarkedIds,
    String? errorMessage,
    String? successMessage,
  }) = _BookmarksState;

  bool isBookmarked(String candidateId) => bookmarkedIds.contains(candidateId);
}
