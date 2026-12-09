import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:m_kemet/src/features/company/domain/usecases/get_company_contact_requests_usecase.dart';
import 'package:m_kemet/src/features/company/presentation/bloc/company_requests_event.dart';
import 'package:m_kemet/src/features/company/presentation/bloc/company_requests_state.dart';

class CompanyRequestsBloc
    extends Bloc<CompanyRequestsEvent, CompanyRequestsState> {
  CompanyRequestsBloc({required this.getRequestsUseCase})
    : super(const CompanyRequestsState()) {
    on<CompanyRequestsFetchRequested>(_onFetchRequested);
    on<CompanyRequestsSessionReset>(_onSessionReset);
  }

  final GetCompanyContactRequestsUseCase getRequestsUseCase;

  /// Awaitable so `RefreshIndicator.onRefresh` completes with the refetch.
  /// Never throws when the bloc was closed before the fetch finished.
  Future<void> fetch({bool isRefresh = false}) {
    if (isClosed) return Future<void>.value();
    final completer = Completer<void>();
    add(
      CompanyRequestsFetchRequested(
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
    emit(const CompanyRequestsState());
  }

  Future<void> _onFetchRequested(
    CompanyRequestsFetchRequested event,
    Emitter<CompanyRequestsState> emit,
  ) async {
    try {
      if (isClosed) return;
      if (!event.isRefresh && state.requests.isEmpty) {
        emit(state.copyWith(status: CompanyRequestsStatus.loading));
      }
      final result = await getRequestsUseCase();
      if (isClosed) return;
      result.fold(
        (failure) => emit(
          state.copyWith(
            status: CompanyRequestsStatus.failure,
            errorMessage: failure.serverException.message,
          ),
        ),
        (requests) => emit(
          state.copyWith(
            status: CompanyRequestsStatus.success,
            requests: requests,
          ),
        ),
      );
    } finally {
      final completer = event.completion;
      if (completer != null && !completer.isCompleted) completer.complete();
    }
  }
}
