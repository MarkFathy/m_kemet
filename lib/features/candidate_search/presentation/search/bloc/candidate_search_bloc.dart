import 'dart:async';

import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:m_kemet/core/network/request_cancellation.dart';
import 'package:m_kemet/features/candidate_search/domain/entities/search/candidate_search_filter_entity.dart';
import 'package:m_kemet/features/candidate_search/domain/entities/search/paginated_candidates_entity.dart';
import 'package:m_kemet/features/candidate_search/domain/entities/shared/candidate_search_failure.dart';
import 'package:m_kemet/features/candidate_search/domain/usecases/lookups/get_candidate_search_lookups_usecase.dart';
import 'package:m_kemet/features/candidate_search/domain/usecases/search/filter_candidates_usecase.dart';
import 'package:m_kemet/features/candidate_search/domain/usecases/search/get_initial_candidates_usecase.dart';
import 'package:m_kemet/features/candidate_search/domain/usecases/search/search_candidates_usecase.dart';
import 'package:m_kemet/features/candidate_search/presentation/search/bloc/candidate_search_event.dart';
import 'package:m_kemet/features/candidate_search/presentation/search/bloc/candidate_search_state.dart';
import 'package:m_kemet/shared/domain/entities/candidate_entity.dart';

class CandidateSearchBloc
    extends Bloc<CandidateSearchEvent, CandidateSearchState> {
  CandidateSearchBloc({
    required this.getInitialCandidatesUseCase,
    required this.searchCandidatesUseCase,
    required this.filterCandidatesUseCase,
    required this.getCandidateSearchLookupsUseCase,
  }) : super(const CandidateSearchState()) {
    on<FetchRequested>(_onFetchRequested);
    on<LoadMoreRequested>(_onLoadMoreRequested, transformer: droppable());
    on<QueryChanged>(_onQueryChanged);
    on<FilterApplied>(_onFilterApplied);
    on<FilterReset>(_onFilterReset);
    on<BookmarkToggled>(_onBookmarkToggled);
    on<BookmarkSynced>(_onBookmarkSynced);
    on<BookmarksSynced>(_onBookmarksSynced);
  }

  final GetInitialCandidatesUseCase getInitialCandidatesUseCase;
  final SearchCandidatesUseCase searchCandidatesUseCase;
  final FilterCandidatesUseCase filterCandidatesUseCase;
  final GetCandidateSearchLookupsUseCase getCandidateSearchLookupsUseCase;

  Timer? _debounceTimer;

  /// Increments on every new fetch so results from a superseded request are
  /// discarded instead of overwriting fresher state.
  int _requestGeneration = 0;

  /// Separate counter for lookups so non-refresh search/filter fetches never
  /// discard an in-flight lookup update while rapid locale switches do.
  int _lookupGeneration = 0;

  RequestCancellation? _fetchCancellation;
  RequestCancellation? _loadMoreCancellation;

  void _cancelFetch() {
    _fetchCancellation?.cancel('superseded');
    _fetchCancellation = null;
  }

  void _cancelLoadMore() {
    _loadMoreCancellation?.cancel('superseded');
    _loadMoreCancellation = null;
  }

  /// Awaitable so `RefreshIndicator.onRefresh` completes with the refetch.
  /// Never throws when the bloc was closed before the fetch finished.
  Future<void> fetch({bool isRefresh = false}) {
    if (isClosed) return Future<void>.value();
    final completer = Completer<void>();
    add(
      CandidateSearchEvent.fetchRequested(
        isRefresh: isRefresh,
        completion: completer,
      ),
    );
    return completer.future;
  }

  Future<void> _onFetchRequested(
    FetchRequested event,
    Emitter<CandidateSearchState> emit,
  ) async {
    try {
      if (isClosed) return;
      await _fetch(
        emit,
        isRefresh: event.isRefresh,
        refreshLookups: event.refreshLookups,
      );
    } finally {
      final completer = event.completion;
      if (completer != null && !completer.isCompleted) completer.complete();
    }
  }

  Future<void> _fetch(
    Emitter<CandidateSearchState> emit, {
    bool isRefresh = false,
    bool refreshLookups = false,
  }) async {
    final generation = ++_requestGeneration;
    _cancelFetch();
    _cancelLoadMore();
    final cancellation = _fetchCancellation = RequestCancellation();

    emit(
      state.copyWith(
        status: isRefresh && state.candidates.isNotEmpty
            ? state.status
            : CandidateSearchStatus.loading,
        currentPage: 1,
        hasMore: true,
        isLoadingMore: false,
        failure: null,
        loadMoreFailure: null,
      ),
    );

    Future<void>? lookups;
    if (refreshLookups ||
        state.topCountries.isEmpty ||
        state.popularProfessions.isEmpty) {
      lookups = _loadLookups(emit, invalidateCache: refreshLookups);
    }

    final result = await _dispatchInitialFetch(cancellation);
    if (lookups != null) {
      await lookups;
    }

    if (isClosed || emit.isDone || generation != _requestGeneration) return;
    _applyInitialResult(result, emit);
  }

  Future<Either<CandidateSearchFailure, PaginatedCandidatesEntity>>
  _dispatchInitialFetch(RequestCancellation cancellation) {
    if (state.activeFilter.hasActiveFilters) {
      if (state.activeFilter.searchQuery.trim().isNotEmpty &&
          state.activeFilter.activeFilterCount == 0) {
        return searchCandidatesUseCase(
          SearchCandidatesParams(
            query: state.activeFilter.searchQuery.trim(),
            cancellation: cancellation,
          ),
        );
      }
      return filterCandidatesUseCase(
        FilterCandidatesParams(
          filter: state.activeFilter,
          cancellation: cancellation,
        ),
      );
    }
    return getInitialCandidatesUseCase(
      GetInitialCandidatesParams(cancellation: cancellation),
    );
  }

  void _applyInitialResult(
    Either<CandidateSearchFailure, PaginatedCandidatesEntity> result,
    Emitter<CandidateSearchState> emit,
  ) {
    result.fold(
      (failure) {
        if (failure is CancelledCandidateSearchFailure) return;
        emit(
          state.copyWith(
            status: CandidateSearchStatus.failure,
            failure: failure,
            isLoadingMore: false,
          ),
        );
      },
      (paginated) => emit(
        state.copyWith(
          status: CandidateSearchStatus.success,
          candidates: paginated.candidates,
          currentPage: paginated.currentPage,
          hasMore: paginated.hasMore && paginated.candidates.isNotEmpty,
          totalCandidates: paginated.total,
          isLoadingMore: false,
          failure: null,
          loadMoreFailure: null,
        ),
      ),
    );
  }

  Future<void> _onLoadMoreRequested(
    LoadMoreRequested event,
    Emitter<CandidateSearchState> emit,
  ) async {
    if (isClosed ||
        state.isLoadingMore ||
        !state.hasMore ||
        state.status != CandidateSearchStatus.success) {
      return;
    }

    final generation = _requestGeneration;
    _cancelLoadMore();
    final cancellation = _loadMoreCancellation = RequestCancellation();
    emit(state.copyWith(isLoadingMore: true, loadMoreFailure: null));
    final nextPage = state.currentPage + 1;

    final result = await _dispatchLoadMore(nextPage, cancellation);

    if (isClosed || emit.isDone || generation != _requestGeneration) return;
    _applyLoadMoreResult(result, emit);
  }

  Future<Either<CandidateSearchFailure, PaginatedCandidatesEntity>>
  _dispatchLoadMore(int nextPage, RequestCancellation cancellation) {
    if (state.activeFilter.hasActiveFilters) {
      if (state.activeFilter.searchQuery.trim().isNotEmpty &&
          state.activeFilter.activeFilterCount == 0) {
        return searchCandidatesUseCase(
          SearchCandidatesParams(
            query: state.activeFilter.searchQuery.trim(),
            page: nextPage,
            cancellation: cancellation,
          ),
        );
      }
      return filterCandidatesUseCase(
        FilterCandidatesParams(
          filter: state.activeFilter,
          page: nextPage,
          cancellation: cancellation,
        ),
      );
    }
    return getInitialCandidatesUseCase(
      GetInitialCandidatesParams(page: nextPage, cancellation: cancellation),
    );
  }

  void _applyLoadMoreResult(
    Either<CandidateSearchFailure, PaginatedCandidatesEntity> result,
    Emitter<CandidateSearchState> emit,
  ) {
    result.fold(
      (failure) {
        if (failure is CancelledCandidateSearchFailure) return;
        emit(state.copyWith(isLoadingMore: false, loadMoreFailure: failure));
      },
      (paginated) {
        final existingIds = state.candidates.map((c) => c.id).toSet();
        final newCandidates = paginated.candidates.where(
          (c) => !existingIds.contains(c.id),
        );
        emit(
          state.copyWith(
            candidates: [...state.candidates, ...newCandidates],
            currentPage: paginated.currentPage,
            hasMore: paginated.hasMore && paginated.candidates.isNotEmpty,
            totalCandidates: paginated.total ?? state.totalCandidates,
            isLoadingMore: false,
            loadMoreFailure: null,
          ),
        );
      },
    );
  }

  Future<void> _loadLookups(
    Emitter<CandidateSearchState> emit, {
    bool invalidateCache = false,
  }) async {
    final lookupGen = ++_lookupGeneration;
    if (invalidateCache) {
      getCandidateSearchLookupsUseCase.invalidateCache();
    }
    emit(state.copyWith(lookupsLoading: true));

    final result = await getCandidateSearchLookupsUseCase();

    if (isClosed || emit.isDone || lookupGen != _lookupGeneration) return;
    result.fold(
      (_) => emit(state.copyWith(lookupsLoading: false)),
      (lookups) => emit(
        state.copyWith(
          lookupsLoading: false,
          topCountries: lookups.topCountries.isNotEmpty
              ? lookups.topCountries
              : state.topCountries,
          popularProfessions: lookups.popularProfessions.isNotEmpty
              ? lookups.popularProfessions
              : state.popularProfessions,
        ),
      ),
    );
  }

  void _onQueryChanged(QueryChanged event, Emitter<CandidateSearchState> emit) {
    if (isClosed) return;
    _debounceTimer?.cancel();
    emit(
      state.copyWith(
        activeFilter: state.activeFilter.copyWith(searchQuery: event.query),
      ),
    );

    if (event.query.trim().isEmpty) {
      add(const CandidateSearchEvent.fetchRequested());
      return;
    }

    _debounceTimer = Timer(const Duration(milliseconds: 400), () {
      add(const CandidateSearchEvent.fetchRequested());
    });
  }

  Future<void> _onFilterApplied(
    FilterApplied event,
    Emitter<CandidateSearchState> emit,
  ) async {
    if (isClosed) return;
    _debounceTimer?.cancel();
    emit(state.copyWith(activeFilter: event.filter));
    await _fetch(emit);
  }

  Future<void> _onFilterReset(
    FilterReset event,
    Emitter<CandidateSearchState> emit,
  ) async {
    if (isClosed) return;
    _debounceTimer?.cancel();
    emit(
      state.copyWith(
        activeFilter: CandidateSearchFilterEntity(
          searchQuery: state.activeFilter.searchQuery,
        ),
      ),
    );
    await _fetch(emit);
  }

  void _onBookmarkToggled(
    BookmarkToggled event,
    Emitter<CandidateSearchState> emit,
  ) {
    if (isClosed) return;
    emit(
      state.copyWith(
        candidates: state.candidates
            .map(
              (c) => c.id == event.candidateId
                  ? c.copyWith(isSaved: !c.isSaved)
                  : c,
            )
            .toList(),
      ),
    );
  }

  void _onBookmarkSynced(
    BookmarkSynced event,
    Emitter<CandidateSearchState> emit,
  ) {
    if (isClosed) return;
    emit(
      state.copyWith(
        candidates: state.candidates
            .map(
              (c) => c.id == event.candidateId
                  ? c.copyWith(isSaved: event.isSaved)
                  : c,
            )
            .toList(),
      ),
    );
  }

  void _onBookmarksSynced(
    BookmarksSynced event,
    Emitter<CandidateSearchState> emit,
  ) {
    if (isClosed) return;
    var changed = false;
    final updated = <CandidateEntity>[];
    for (final c in state.candidates) {
      final serverSaved = event.bookmarkedIds.contains(c.id);
      if (c.isSaved != serverSaved) {
        changed = true;
        updated.add(c.copyWith(isSaved: serverSaved));
      } else {
        updated.add(c);
      }
    }
    if (!changed) return;
    emit(state.copyWith(candidates: updated));
  }

  @override
  Future<void> close() {
    _debounceTimer?.cancel();
    _cancelFetch();
    _cancelLoadMore();
    return super.close();
  }
}
