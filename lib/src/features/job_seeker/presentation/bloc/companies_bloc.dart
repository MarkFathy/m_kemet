import 'dart:async';

import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:m_kemet/src/core/error/exceptions.dart';
import 'package:m_kemet/src/features/job_seeker/domain/usecases/get_companies_usecase.dart';
import 'package:m_kemet/src/features/job_seeker/presentation/bloc/companies_event.dart';
import 'package:m_kemet/src/features/job_seeker/presentation/bloc/companies_state.dart';

class CompaniesBloc extends Bloc<CompaniesEvent, CompaniesState> {
  CompaniesBloc({required this.getCompaniesUseCase})
    : super(const CompaniesState()) {
    on<CompaniesFetchRequested>(_onFetchRequested);
    on<CompaniesLoadMoreRequested>(
      _onLoadMoreRequested,
      transformer: droppable(),
    );
    on<CompaniesCompanyAppliedMarked>(_onCompanyAppliedMarked);
  }

  final GetCompaniesUseCase getCompaniesUseCase;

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
  Future<void> fetch({bool isRefresh = false}) {
    if (isClosed) return Future<void>.value();
    final completer = Completer<void>();
    add(
      CompaniesEvent.fetchRequested(
        isRefresh: isRefresh,
        completion: completer,
      ),
    );
    return completer.future;
  }

  Future<void> _onFetchRequested(
    CompaniesFetchRequested event,
    Emitter<CompaniesState> emit,
  ) async {
    try {
      if (isClosed) return;
      final generation = ++_requestGeneration;
      _cancelFetch();
      _cancelLoadMore();
      final cancelToken = _fetchCancelToken = CancelToken();

      emit(
        state.copyWith(
          status: event.isRefresh && state.companies.isNotEmpty
              ? state.status
              : CompaniesStatus.loading,
          currentPage: 1,
          hasMore: true,
          isLoadingMore: false,
        ),
      );

      final result = await getCompaniesUseCase(
        const GetCompaniesParams(),
        cancelToken: cancelToken,
      );

      if (isClosed || generation != _requestGeneration) return;

      result.fold(
        (failure) {
          if (failure.serverException is CancelledException) return;
          emit(
            state.copyWith(
              status: CompaniesStatus.failure,
              errorMessage: failure.serverException.message,
              isLoadingMore: false,
            ),
          );
        },
        (paginated) => emit(
          state.copyWith(
            status: CompaniesStatus.success,
            companies: paginated.companies,
            currentPage: paginated.currentPage,
            hasMore: paginated.hasMore && paginated.companies.isNotEmpty,
            totalCompanies: paginated.total,
            isLoadingMore: false,
            errorMessage: null,
          ),
        ),
      );
    } finally {
      final completer = event.completion;
      if (completer != null && !completer.isCompleted) completer.complete();
    }
  }

  Future<void> _onLoadMoreRequested(
    CompaniesLoadMoreRequested event,
    Emitter<CompaniesState> emit,
  ) async {
    if (isClosed ||
        state.isLoadingMore ||
        !state.hasMore ||
        state.status == CompaniesStatus.loading) {
      return;
    }

    final generation = _requestGeneration;
    _cancelLoadMore();
    final cancelToken = _loadMoreCancelToken = CancelToken();
    emit(state.copyWith(isLoadingMore: true));
    final nextPage = state.currentPage + 1;

    final result = await getCompaniesUseCase(
      GetCompaniesParams(page: nextPage),
      cancelToken: cancelToken,
    );

    if (isClosed || generation != _requestGeneration) return;

    result.fold(
      (failure) {
        if (failure.serverException is CancelledException) return;
        emit(state.copyWith(isLoadingMore: false));
      },
      (paginated) {
        final existingIds = state.companies.map((c) => c.id).toSet();
        final newCompanies = paginated.companies.where(
          (c) => !existingIds.contains(c.id),
        );
        emit(
          state.copyWith(
            companies: [...state.companies, ...newCompanies],
            currentPage: paginated.currentPage,
            hasMore: paginated.hasMore && paginated.companies.isNotEmpty,
            totalCompanies: paginated.total ?? state.totalCompanies,
            isLoadingMore: false,
          ),
        );
      },
    );
  }

  void _onCompanyAppliedMarked(
    CompaniesCompanyAppliedMarked event,
    Emitter<CompaniesState> emit,
  ) {
    final updated = state.companies
        .map(
          (c) => c.id == event.companyId ? c.copyWith(hasApplied: true) : c,
        )
        .toList();
    emit(state.copyWith(companies: updated));
  }

  @override
  Future<void> close() {
    _cancelFetch();
    _cancelLoadMore();
    return super.close();
  }
}
