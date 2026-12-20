import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:m_kemet/src/core/usecases/usecase.dart';
import 'package:m_kemet/src/features/bookmarks/domain/usecases/get_bookmarks_usecase.dart';
import 'package:m_kemet/src/features/bookmarks/domain/usecases/toggle_bookmark_usecase.dart';
import 'package:m_kemet/src/features/bookmarks/presentation/bloc/bookmarks_event.dart';
import 'package:m_kemet/src/features/bookmarks/presentation/bloc/bookmarks_state.dart';
import 'package:m_kemet/src/features/company/domain/entities/candidate_entity.dart';

class BookmarksBloc extends Bloc<BookmarksEvent, BookmarksState> {
  BookmarksBloc({
    required this.getBookmarksUseCase,
    required this.toggleBookmarkUseCase,
  }) : super(const BookmarksState()) {
    on<BookmarksFetchRequested>(_onFetchRequested);
    on<BookmarksToggleRequested>(_onToggled);
    on<BookmarksSessionReset>(_onSessionReset);
  }

  final GetBookmarksUseCase getBookmarksUseCase;
  final ToggleBookmarkUseCase toggleBookmarkUseCase;
  final Set<String> _inFlightCandidateIds = {};

  void _onSessionReset(
    BookmarksSessionReset event,
    Emitter<BookmarksState> emit,
  ) {
    if (isClosed) return;
    _inFlightCandidateIds.clear();
    emit(const BookmarksState());
  }

  Future<void> _onFetchRequested(
    BookmarksFetchRequested event,
    Emitter<BookmarksState> emit,
  ) async {
    if (isClosed) return;
    if (state.bookmarkedCandidates.isEmpty) {
      emit(state.copyWith(status: BookmarksStatus.loading));
    }
    final result = await getBookmarksUseCase(const NoParams());
    if (isClosed) return;
    result.fold(
      (failure) => emit(
        state.copyWith(
          status: BookmarksStatus.failure,
          errorMessage: failure.serverException.message,
        ),
      ),
      (candidates) => emit(
        state.copyWith(
          status: BookmarksStatus.success,
          bookmarkedCandidates: candidates,
          bookmarkedIds: candidates.map((c) => c.id).toSet(),
        ),
      ),
    );
  }

  Future<void> _onToggled(
    BookmarksToggleRequested event,
    Emitter<BookmarksState> emit,
  ) async {
    if (isClosed) return;
    final candidate = event.candidate;
    final candidateId = candidate.id;
    if (!_inFlightCandidateIds.add(candidateId)) return;
    final wasBookmarked = state.isBookmarked(candidateId);
    final willBeBookmarked = !wasBookmarked;

    try {
      // 1. Instant optimistic UI update
      final updatedIds = Set<String>.from(state.bookmarkedIds);
      final updatedCandidates = List<CandidateEntity>.from(
        state.bookmarkedCandidates,
      );

      if (willBeBookmarked) {
        updatedIds.add(candidateId);
        if (!updatedCandidates.any((c) => c.id == candidateId)) {
          updatedCandidates.add(candidate.copyWith(isSaved: true));
        }
      } else {
        updatedIds.remove(candidateId);
        updatedCandidates.removeWhere((c) => c.id == candidateId);
      }

      emit(
        state.copyWith(
          bookmarkedIds: updatedIds,
          bookmarkedCandidates: updatedCandidates,
          errorMessage: null,
          successMessage: null,
        ),
      );

      // 2. Background API call
      final result = await toggleBookmarkUseCase(candidateId);
      if (isClosed) return;
      result.fold(
        (failure) {
          final rollbackIds = Set<String>.from(state.bookmarkedIds);
          final rollbackCandidates = List<CandidateEntity>.from(
            state.bookmarkedCandidates,
          );

          if (wasBookmarked) {
            rollbackIds.add(candidateId);
            if (!rollbackCandidates.any((c) => c.id == candidateId)) {
              rollbackCandidates.add(candidate.copyWith(isSaved: true));
            }
          } else {
            rollbackIds.remove(candidateId);
            rollbackCandidates.removeWhere((c) => c.id == candidateId);
          }

          emit(
            state.copyWith(
              bookmarkedIds: rollbackIds,
              bookmarkedCandidates: rollbackCandidates,
              errorMessage: failure.serverException.message,
              successMessage: null,
            ),
          );
        },
        (confirmedCandidate) {
          if (confirmedCandidate.isSaved != willBeBookmarked) {
            final serverIds = Set<String>.from(state.bookmarkedIds);
            final serverCandidates = List<CandidateEntity>.from(
              state.bookmarkedCandidates,
            );

            if (confirmedCandidate.isSaved) {
              serverIds.add(candidateId);
              if (!serverCandidates.any((c) => c.id == candidateId)) {
                serverCandidates.add(candidate.copyWith(isSaved: true));
              }
            } else {
              serverIds.remove(candidateId);
              serverCandidates.removeWhere((c) => c.id == candidateId);
            }

            emit(
              state.copyWith(
                bookmarkedIds: serverIds,
                bookmarkedCandidates: serverCandidates,
              ),
            );
          }

          if (isClosed) return;
          emit(
            state.copyWith(
              errorMessage: null,
              successMessage: confirmedCandidate.isSaved
                  ? S.current.bookmarkAddedSuccess
                  : S.current.bookmarkRemovedSuccess,
            ),
          );
        },
      );
    } finally {
      _inFlightCandidateIds.remove(candidateId);
    }
  }
}
