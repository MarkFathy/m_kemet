import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:m_kemet/features/bookmarks/domain/entities/shared/bookmarks_failure.dart';
import 'package:m_kemet/features/bookmarks/domain/usecases/bookmarks/get_bookmarks_usecase.dart';
import 'package:m_kemet/features/bookmarks/domain/usecases/bookmarks/toggle_bookmark_usecase.dart';
import 'package:m_kemet/features/bookmarks/presentation/saved/bloc/bookmarks_bloc.dart';
import 'package:m_kemet/features/bookmarks/presentation/saved/bloc/bookmarks_event.dart';
import 'package:m_kemet/features/bookmarks/presentation/saved/bloc/bookmarks_state.dart';
import 'package:m_kemet/shared/domain/entities/candidate_entity.dart';
import 'package:mocktail/mocktail.dart';

class _MockGetBookmarks extends Mock implements GetBookmarksUseCase {}

class _MockToggleBookmark extends Mock implements ToggleBookmarkUseCase {}

void main() {
  late _MockGetBookmarks getBookmarks;
  late _MockToggleBookmark toggleBookmark;

  const candidate = CandidateEntity(
    id: '10',
    name: 'Mona',
    profession: 'Nurse',
  );

  setUp(() {
    getBookmarks = _MockGetBookmarks();
    toggleBookmark = _MockToggleBookmark();
  });

  group('BookmarksBloc', () {
    blocTest<BookmarksBloc, BookmarksState>(
      'emits [loading, success] on fetchRequested',
      build: () {
        when(
          () => getBookmarks(cancellation: any(named: 'cancellation')),
        ).thenAnswer((_) async => const Right([candidate]));
        return BookmarksBloc(
          getBookmarksUseCase: getBookmarks,
          toggleBookmarkUseCase: toggleBookmark,
        );
      },
      act: (bloc) => bloc.add(const BookmarksEvent.fetchRequested()),
      expect: () => [
        const BookmarksState(status: BookmarksStatus.loading),
        const BookmarksState(
          status: BookmarksStatus.success,
          bookmarkedCandidates: [candidate],
          bookmarkedIds: {'10'},
        ),
      ],
    );

    blocTest<BookmarksBloc, BookmarksState>(
      'optimistically adds bookmark and emits BookmarksFeedback.added',
      build: () {
        when(() => toggleBookmark('10')).thenAnswer(
          (_) async => Right(candidate.copyWith(isSaved: true)),
        );
        return BookmarksBloc(
          getBookmarksUseCase: getBookmarks,
          toggleBookmarkUseCase: toggleBookmark,
        );
      },
      act: (bloc) => bloc.add(const BookmarksEvent.toggleRequested(candidate)),
      expect: () => [
        BookmarksState(
          bookmarkedIds: const {'10'},
          bookmarkedCandidates: [candidate.copyWith(isSaved: true)],
        ),
        BookmarksState(
          bookmarkedIds: const {'10'},
          bookmarkedCandidates: [candidate.copyWith(isSaved: true)],
          feedback: BookmarksFeedback.added,
        ),
      ],
    );

    blocTest<BookmarksBloc, BookmarksState>(
      'rolls back optimistic toggle and emits typed failure on error',
      build: () {
        when(() => toggleBookmark('10')).thenAnswer(
          (_) async => const Left(BookmarksFailure.network()),
        );
        return BookmarksBloc(
          getBookmarksUseCase: getBookmarks,
          toggleBookmarkUseCase: toggleBookmark,
        );
      },
      act: (bloc) => bloc.add(const BookmarksEvent.toggleRequested(candidate)),
      expect: () => [
        BookmarksState(
          bookmarkedIds: const {'10'},
          bookmarkedCandidates: [candidate.copyWith(isSaved: true)],
        ),
        const BookmarksState(failure: BookmarksFailure.network()),
      ],
    );

    blocTest<BookmarksBloc, BookmarksState>(
      'resets state on sessionReset',
      build: () {
        when(
          () => getBookmarks(cancellation: any(named: 'cancellation')),
        ).thenAnswer((_) async => const Right([candidate]));
        return BookmarksBloc(
          getBookmarksUseCase: getBookmarks,
          toggleBookmarkUseCase: toggleBookmark,
        );
      },
      act: (bloc) {
        bloc
          ..add(const BookmarksEvent.fetchRequested())
          ..add(const BookmarksEvent.sessionReset());
      },
      expect: () => [
        const BookmarksState(status: BookmarksStatus.loading),
        const BookmarksState(
          status: BookmarksStatus.success,
          bookmarkedCandidates: [candidate],
          bookmarkedIds: {'10'},
        ),
        const BookmarksState(),
      ],
    );
  });
}
