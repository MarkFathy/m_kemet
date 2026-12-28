import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:m_kemet/shared/domain/entities/candidate_entity.dart';

part 'bookmarks_event.freezed.dart';

@freezed
sealed class BookmarksEvent with _$BookmarksEvent {
  const factory BookmarksEvent.fetchRequested() = BookmarksFetchRequested;
  const factory BookmarksEvent.toggleRequested(CandidateEntity candidate) =
      BookmarksToggleRequested;
  const factory BookmarksEvent.sessionReset() = BookmarksSessionReset;
}
