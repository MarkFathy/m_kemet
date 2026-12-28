import 'dart:async';

import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:m_kemet/core/network/internet_connection_service.dart';
import 'package:m_kemet/core/network/request_cancellation.dart';
import 'package:m_kemet/features/job_seeker/domain/entities/shared/job_seeker_failure.dart';
import 'package:m_kemet/features/job_seeker/domain/usecases/companies/get_companies_usecase.dart';
import 'package:m_kemet/features/job_seeker/presentation/companies/bloc/companies_event.dart';
import 'package:m_kemet/features/job_seeker/presentation/companies/bloc/companies_state.dart';

class CompaniesBloc extends Bloc<CompaniesEvent, CompaniesState> {
  CompaniesBloc({
    required this.getCompaniesUseCase,
    required this.internetConnectionService,
  }) : super(const CompaniesState()) {
    on<CompaniesFetchRequested>(_onFetchRequested);
    on<CompaniesLoadMoreRequested>(
      _onLoadMoreRequested,
      transformer: droppable(),
    );
    on<CompaniesCompanyAppliedMarked>(_onCompanyAppliedMarked);

    _connectivitySub = internetConnectionService.connectivityRestoredStream
        .listen((_) {
          if (isClosed ||
              state.status == CompaniesStatus.loading ||
              state.isLoadingMore) {
            return;
          }
          // Preserve baseline reconnect behavior: reset pagination to page 1.
          add(const CompaniesEvent.fetchRequested(isRefresh: true));
        });
  }

  final GetCompaniesUseCase getCompaniesUseCase;
  final IInternetConnectionService internetConnectionService;

  StreamSubscription<void>? _connectivitySub;
  int _requestGeneration = 0;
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

  /// Awaitable so `RefreshIndicator.onRefresh` always completes even if skipped.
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
      final cancellation = _fetchCancellation = RequestCancellation();

      emit(
        state.copyWith(
          status: event.isRefresh && state.companies.isNotEmpty
              ? state.status
              : CompaniesStatus.loading,
          currentPage: 1,
          hasMore: true,
          isLoadingMore: false,
          failure: null,
          loadMoreFailure: null,
        ),
      );

      final result = await getCompaniesUseCase(
        GetCompaniesParams(cancellation: cancellation),
      );

      if (isClosed || emit.isDone || generation != _requestGeneration) return;

      result.fold(
        (failure) {
          if (failure is CancelledJobSeekerFailure) return;
          emit(
            state.copyWith(
              status: CompaniesStatus.failure,
              failure: failure,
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
            failure: null,
            loadMoreFailure: null,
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
    final cancellation = _loadMoreCancellation = RequestCancellation();
    emit(state.copyWith(isLoadingMore: true, loadMoreFailure: null));
    final nextPage = state.currentPage + 1;

    final result = await getCompaniesUseCase(
      GetCompaniesParams(page: nextPage, cancellation: cancellation),
    );

    if (isClosed || emit.isDone || generation != _requestGeneration) return;

    result.fold(
      (failure) {
        if (failure is CancelledJobSeekerFailure) return;
        emit(state.copyWith(isLoadingMore: false, loadMoreFailure: failure));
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
            loadMoreFailure: null,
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
  Future<void> close() async {
    _cancelFetch();
    _cancelLoadMore();
    await _connectivitySub?.cancel();
    _connectivitySub = null;
    await super.close();
  }
}
