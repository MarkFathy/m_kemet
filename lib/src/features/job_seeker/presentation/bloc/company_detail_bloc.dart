import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:m_kemet/src/core/error/exceptions.dart';
import 'package:m_kemet/src/features/job_seeker/domain/entities/company_listing_entity.dart';
import 'package:m_kemet/src/features/job_seeker/domain/usecases/get_company_detail_usecase.dart';
import 'package:m_kemet/src/features/job_seeker/presentation/bloc/company_detail_event.dart';
import 'package:m_kemet/src/features/job_seeker/presentation/bloc/company_detail_state.dart';

class CompanyDetailBloc extends Bloc<CompanyDetailEvent, CompanyDetailState> {
  CompanyDetailBloc({
    required this.getCompanyDetailUseCase,
    required int companyId,
    CompanyListingEntity? initialCompany,
  }) : super(
         CompanyDetailState(companyId: companyId, company: initialCompany),
       ) {
    on<CompanyDetailFetchRequested>(_onFetchRequested);
  }

  final GetCompanyDetailUseCase getCompanyDetailUseCase;

  int _requestGeneration = 0;
  CancelToken? _cancelToken;

  void _cancelInFlight() {
    _cancelToken?.cancel('superseded');
    _cancelToken = null;
  }

  /// Awaitable so `RefreshIndicator.onRefresh` completes with the refetch.
  Future<void> fetchDetail({bool isRefresh = false}) {
    if (isClosed) return Future<void>.value();
    final completer = Completer<void>();
    add(
      CompanyDetailEvent.fetchRequested(
        isRefresh: isRefresh,
        completion: completer,
      ),
    );
    return completer.future;
  }

  Future<void> _onFetchRequested(
    CompanyDetailFetchRequested event,
    Emitter<CompanyDetailState> emit,
  ) async {
    try {
      if (isClosed) return;
      final generation = ++_requestGeneration;
      _cancelInFlight();
      final cancelToken = _cancelToken = CancelToken();

      if (!event.isRefresh || state.company == null) {
        emit(
          state.copyWith(
            status: CompanyDetailStatus.loading,
            errorMessage: null,
          ),
        );
      }

      final result = await getCompanyDetailUseCase(
        state.companyId,
        cancelToken: cancelToken,
      );

      if (isClosed || generation != _requestGeneration) return;

      result.fold(
        (failure) {
          if (failure.serverException is CancelledException) return;
          emit(
            state.copyWith(
              status: CompanyDetailStatus.failure,
              errorMessage: failure.serverException.message,
            ),
          );
        },
        (detailedCompany) => emit(
          state.copyWith(
            status: CompanyDetailStatus.success,
            company: detailedCompany,
            errorMessage: null,
          ),
        ),
      );
    } finally {
      final completer = event.completion;
      if (completer != null && !completer.isCompleted) completer.complete();
    }
  }

  @override
  Future<void> close() {
    _cancelInFlight();
    return super.close();
  }
}
