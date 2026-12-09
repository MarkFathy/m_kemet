import 'package:m_kemet/src/features/company/domain/entities/candidate_entity.dart';

sealed class BookmarksEvent {
  const BookmarksEvent();
}

class BookmarksFetchRequested extends BookmarksEvent {
  const BookmarksFetchRequested();
}

class BookmarksToggleRequested extends BookmarksEvent {
  const BookmarksToggleRequested(this.candidate);
  final CandidateEntity candidate;
}

class BookmarksSessionReset extends BookmarksEvent {
  const BookmarksSessionReset();
}
