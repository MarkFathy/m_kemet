import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:m_kemet/core/network/request_cancellation.dart';
import 'package:m_kemet/features/bookmarks/domain/entities/shared/bookmarks_failure.dart';
import 'package:m_kemet/features/bookmarks/domain/usecases/bookmarks/get_bookmarks_usecase.dart';
import 'package:m_kemet/features/bookmarks/domain/usecases/bookmarks/toggle_bookmark_usecase.dart';
import 'package:m_kemet/features/bookmarks/presentation/saved/bloc/bookmarks_event.dart';
import 'package:m_kemet/features/bookmarks/presentation/saved/bloc/bookmarks_state.dart';
import 'package:m_kemet/shared/domain/entities/candidate_entity.dart';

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
  RequestCancellation? _activeFetchCancellation;
  int _sessionGeneration = 0;

  void _onSessionReset(
    BookmarksSessionReset event,
    Emitter<BookmarksState> emit,
  ) {
    if (isClosed || emit.isDone) return;
    _sessionGeneration++;
    _activeFetchCancellation?.cancel();
    _activeFetchCancellation = null;
    _inFlightCandidateIds.clear();
    emit(const BookmarksState());
  }

  Future<void> _onFetchRequested(
    BookmarksFetchRequested event,
    Emitter<BookmarksState> emit,
  ) async {
    if (isClosed || emit.isDone) return;
    final requestGen = _sessionGeneration;
    _activeFetchCancellation?.cancel();
    final cancellation = RequestCancellation();
    _activeFetchCancellation = cancellation;

    if (state.bookmarkedCandidates.isEmpty) {
      emit(state.copyWith(status: BookmarksStatus.loading, failure: null));
    }
    final result = await getBookmarksUseCase(cancellation: cancellation);
    if (identical(_activeFetchCancellation, cancellation)) {
      _activeFetchCancellation = null;
    }
    if (isClosed || emit.isDone || requestGen != _sessionGeneration) return;
    result.fold(
      (failure) {
        if (failure is CancelledBookmarksFailure) return;
        emit(state.copyWith(status: BookmarksStatus.failure, failure: failure));
      },
      (candidates) => emit(
        state.copyWith(
          status: BookmarksStatus.success,
          bookmarkedCandidates: candidates,
          bookmarkedIds: candidates.map((c) => c.id).toSet(),
          failure: null,
        ),
      ),
    );
  }

  Future<void> _onToggled(
    BookmarksToggleRequested event,
    Emitter<BookmarksState> emit,
  ) async {
    if (isClosed || emit.isDone) return;
    final requestGen = _sessionGeneration;
    final candidate = event.candidate;
    final candidateId = candidate.id;
    if (!_inFlightCandidateIds.add(candidateId)) return;
    final wasBookmarked = state.isBookmarked(candidateId);
    final willBeBookmarked = !wasBookmarked;

    try {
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
          failure: null,
          feedback: null,
        ),
      );

      final result = await toggleBookmarkUseCase(candidateId);
      if (isClosed || emit.isDone || requestGen != _sessionGeneration) return;
      result.fold(
        (failure) {
          if (failure is CancelledBookmarksFailure) return;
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
              failure: failure,
              feedback: null,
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

          if (isClosed || emit.isDone) return;
          emit(
            state.copyWith(
              failure: null,
              feedback: confirmedCandidate.isSaved
                  ? BookmarksFeedback.added
                  : BookmarksFeedback.removed,
            ),
          );
        },
      );
    } finally {
      _inFlightCandidateIds.remove(candidateId);
    }
  }

  @override
  Future<void> close() {
    _activeFetchCancellation?.cancel();
    _activeFetchCancellation = null;
    return super.close();
  }
}
