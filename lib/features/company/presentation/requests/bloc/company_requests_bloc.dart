import 'dart:async';

import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:m_kemet/core/network/internet_connection_service.dart';
import 'package:m_kemet/core/network/request_cancellation.dart';
import 'package:m_kemet/features/company/domain/entities/shared/company_failure.dart';
import 'package:m_kemet/features/company/domain/usecases/requests/get_company_contact_requests_usecase.dart';
import 'package:m_kemet/features/company/presentation/requests/bloc/company_requests_event.dart';
import 'package:m_kemet/features/company/presentation/requests/bloc/company_requests_state.dart';

class CompanyRequestsBloc
    extends Bloc<CompanyRequestsEvent, CompanyRequestsState> {
  CompanyRequestsBloc({
    required this.getRequestsUseCase,
    IInternetConnectionService? internetConnectionService,
  }) : super(const CompanyRequestsState()) {
    on<CompanyRequestsFetchRequested>(_onFetchRequested);
    on<CompanyRequestsConnectivityRestored>(
      _onConnectivityRestored,
      transformer: droppable(),
    );
    on<CompanyRequestsSessionReset>(_onSessionReset);

    if (internetConnectionService != null) {
      _connectivitySubscription = internetConnectionService
          .connectivityRestoredStream
          .listen((_) {
            if (!isClosed) {
              add(const CompanyRequestsEvent.connectivityRestored());
            }
          });
    }
  }

  final GetCompanyContactRequestsUseCase getRequestsUseCase;
  StreamSubscription<void>? _connectivitySubscription;
  RequestCancellation? _activeCancellation;
  int _sessionGeneration = 0;
  bool _hasActiveSession = false;

  /// Awaitable so `RefreshIndicator.onRefresh` completes with the refetch.
  /// Never throws when the bloc was closed before the fetch finished.
  Future<void> fetch({bool isRefresh = false}) {
    if (isClosed) return Future<void>.value();
    final completer = Completer<void>();
    add(
      CompanyRequestsEvent.fetchRequested(
        isRefresh: isRefresh,
        completion: completer,
      ),
    );
    return completer.future;
  }

  void _onSessionReset(
    CompanyRequestsSessionReset event,
    Emitter<CompanyRequestsState> emit,
  ) {
    _sessionGeneration++;
    _hasActiveSession = false;
    _activeCancellation?.cancel();
    _activeCancellation = null;
    emit(const CompanyRequestsState());
  }

  Future<void> _onConnectivityRestored(
    CompanyRequestsConnectivityRestored event,
    Emitter<CompanyRequestsState> emit,
  ) async {
    if (!_hasActiveSession || state.status == CompanyRequestsStatus.loading) {
      return;
    }
    await _runFetch(isRefresh: true, emit: emit);
  }

  Future<void> _onFetchRequested(
    CompanyRequestsFetchRequested event,
    Emitter<CompanyRequestsState> emit,
  ) async {
    _hasActiveSession = true;
    try {
      await _runFetch(isRefresh: event.isRefresh, emit: emit);
    } finally {
      final completer = event.completion;
      if (completer != null && !completer.isCompleted) completer.complete();
    }
  }

  Future<void> _runFetch({
    required bool isRefresh,
    required Emitter<CompanyRequestsState> emit,
  }) async {
    if (isClosed || emit.isDone) return;

    final requestGen = _sessionGeneration;
    _activeCancellation?.cancel();
    final cancellation = RequestCancellation();
    _activeCancellation = cancellation;

    if (!isRefresh && state.requests.isEmpty) {
      emit(
        state.copyWith(
          status: CompanyRequestsStatus.loading,
          failure: null,
        ),
      );
    }

    final result = await getRequestsUseCase(cancellation: cancellation);
    if (identical(_activeCancellation, cancellation)) {
      _activeCancellation = null;
    }
    if (isClosed || emit.isDone || requestGen != _sessionGeneration) return;

    result.fold(
      (failure) {
        if (failure is CancelledCompanyFailure) return;
        emit(
          state.copyWith(
            status: CompanyRequestsStatus.failure,
            failure: failure,
          ),
        );
      },
      (requests) => emit(
        state.copyWith(
          status: CompanyRequestsStatus.success,
          requests: requests,
          failure: null,
        ),
      ),
    );
  }

  @override
  Future<void> close() async {
    await _connectivitySubscription?.cancel();
    _activeCancellation?.cancel();
    _activeCancellation = null;
    await super.close();
  }
}
