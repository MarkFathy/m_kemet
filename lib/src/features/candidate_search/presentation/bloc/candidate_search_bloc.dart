import 'dart:async';

import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:m_kemet/src/core/error/exceptions.dart';
import 'package:m_kemet/src/core/error/failure.dart';
import 'package:m_kemet/src/core/usecases/usecase.dart';
import 'package:m_kemet/src/features/auth/domain/entities/country_entity.dart';
import 'package:m_kemet/src/features/candidate_search/domain/entities/candidate_search_filter_entity.dart';
import 'package:m_kemet/src/features/candidate_search/domain/entities/paginated_candidates_entity.dart';
import 'package:m_kemet/src/features/candidate_search/domain/usecases/filter_candidates_usecase.dart';
import 'package:m_kemet/src/features/candidate_search/domain/usecases/get_initial_candidates_usecase.dart';
import 'package:m_kemet/src/features/candidate_search/domain/usecases/get_popular_professions_usecase.dart';
import 'package:m_kemet/src/features/candidate_search/domain/usecases/get_top_countries_usecase.dart';
import 'package:m_kemet/src/features/candidate_search/domain/usecases/search_candidates_usecase.dart';
import 'package:m_kemet/src/features/candidate_search/presentation/bloc/candidate_search_event.dart';
import 'package:m_kemet/src/features/candidate_search/presentation/bloc/candidate_search_state.dart';
import 'package:m_kemet/src/features/company/domain/entities/candidate_entity.dart';
import 'package:m_kemet/src/features/job_seeker/domain/entities/profession_entity.dart';

class CandidateSearchBloc
    extends Bloc<CandidateSearchEvent, CandidateSearchState> {
  CandidateSearchBloc({
    required this.getInitialCandidatesUseCase,
    required this.searchCandidatesUseCase,
    required this.filterCandidatesUseCase,
    required this.getTopCountriesUseCase,
    required this.getPopularProfessionsUseCase,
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
  final GetTopCountriesUseCase getTopCountriesUseCase;
  final GetPopularProfessionsUseCase getPopularProfessionsUseCase;

  Timer? _debounceTimer;

  /// Increments on every new fetch so results from a superseded request are
  /// discarded instead of overwriting fresher state.
  int _requestGeneration = 0;

  CancelToken? _fetchCancelToken;
  CancelToken? _loadMoreCancelToken;

  void _cancelFetch() {
    _fetchCancelToken?.cancel('superseded');
    _fetchCancelToken = null;
  }

  void _cancelLoadMore() {
    _loadMoreCancelToken?.cancel('superseded');
    _loadMoreCancelToken = null;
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
    final cancelToken = _fetchCancelToken = CancelToken();

    emit(
      state.copyWith(
        status: isRefresh && state.candidates.isNotEmpty
            ? state.status
            : CandidateSearchStatus.loading,
        currentPage: 1,
        hasMore: true,
        isLoadingMore: false,
      ),
    );

    Future<void>? lookups;
    if (refreshLookups ||
        state.topCountries.isEmpty ||
        state.popularProfessions.isEmpty) {
      lookups = _loadLookups(emit);
    }

    final result = await _dispatchInitialFetch(cancelToken);
    if (lookups != null) {
      await lookups;
    }

    if (isClosed || generation != _requestGeneration) return;
    _applyInitialResult(result, emit);
  }

  Future<Either<Failure, PaginatedCandidatesEntity>> _dispatchInitialFetch(
    CancelToken cancelToken,
  ) {
    if (state.activeFilter.hasActiveFilters) {
      if (state.activeFilter.searchQuery.trim().isNotEmpty &&
          state.activeFilter.activeFilterCount == 0) {
        return searchCandidatesUseCase(
          SearchCandidatesParams(query: state.activeFilter.searchQuery.trim()),
          cancelToken: cancelToken,
        );
      }
      return filterCandidatesUseCase(
        FilterCandidatesParams(filter: state.activeFilter),
        cancelToken: cancelToken,
      );
    }
    return getInitialCandidatesUseCase(1, cancelToken: cancelToken);
  }

  void _applyInitialResult(
    Either<Failure, PaginatedCandidatesEntity> result,
    Emitter<CandidateSearchState> emit,
  ) {
    result.fold(
      (failure) {
        if (failure.serverException is CancelledException) return;
        emit(
          state.copyWith(
            status: CandidateSearchStatus.failure,
            errorMessage: failure.serverException.message,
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
          errorMessage: null,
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
    final cancelToken = _loadMoreCancelToken = CancelToken();
    emit(state.copyWith(isLoadingMore: true));
    final nextPage = state.currentPage + 1;

    final result = await _dispatchLoadMore(nextPage, cancelToken);

    if (isClosed || generation != _requestGeneration) return;
    _applyLoadMoreResult(result, nextPage, emit);
  }

  Future<Either<Failure, PaginatedCandidatesEntity>> _dispatchLoadMore(
    int nextPage,
    CancelToken cancelToken,
  ) {
    if (state.activeFilter.hasActiveFilters) {
      if (state.activeFilter.searchQuery.trim().isNotEmpty &&
          state.activeFilter.activeFilterCount == 0) {
        return searchCandidatesUseCase(
          SearchCandidatesParams(
            query: state.activeFilter.searchQuery.trim(),
            page: nextPage,
          ),
          cancelToken: cancelToken,
        );
      }
      return filterCandidatesUseCase(
        FilterCandidatesParams(filter: state.activeFilter, page: nextPage),
        cancelToken: cancelToken,
      );
    }
    return getInitialCandidatesUseCase(nextPage, cancelToken: cancelToken);
  }

  void _applyLoadMoreResult(
    Either<Failure, PaginatedCandidatesEntity> result,
    int requestedPage,
    Emitter<CandidateSearchState> emit,
  ) {
    result.fold(
      (failure) {
        if (failure.serverException is CancelledException) return;
        emit(state.copyWith(isLoadingMore: false));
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
          ),
        );
      },
    );
  }

  Future<void> _loadLookups(Emitter<CandidateSearchState> emit) async {
    emit(state.copyWith(lookupsLoading: true));

    final (countriesResult, professionsResult) = await (
      getTopCountriesUseCase(const NoParams()),
      getPopularProfessionsUseCase(const NoParams()),
    ).wait;

    final countries = countriesResult.getOrElse((_) => <CountryEntity>[]);
    final professions = professionsResult.getOrElse((_) => <ProfessionEntity>[]);

    if (isClosed) return;
    emit(
      state.copyWith(
        lookupsLoading: false,
        topCountries: countries.isNotEmpty ? countries : state.topCountries,
        popularProfessions: professions.isNotEmpty
            ? professions
            : state.popularProfessions,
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
