import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:m_kemet/src/core/error/exceptions.dart';
import 'package:m_kemet/src/features/job_seeker/domain/entities/company_listing_entity.dart';
import 'package:m_kemet/src/features/job_seeker/domain/usecases/apply_to_company_usecase.dart';
import 'package:m_kemet/src/features/job_seeker/domain/usecases/get_candidate_profile_usecase.dart';
import 'package:m_kemet/src/features/job_seeker/domain/usecases/get_company_detail_usecase.dart';
import 'package:m_kemet/src/features/job_seeker/presentation/bloc/company_detail_event.dart';
import 'package:m_kemet/src/features/job_seeker/presentation/bloc/company_detail_state.dart';

class CompanyDetailBloc extends Bloc<CompanyDetailEvent, CompanyDetailState> {
  CompanyDetailBloc({
    required this.getCompanyDetailUseCase,
    required this.getCandidateProfileUseCase,
    required this.applyToCompanyUseCase,
    required int companyId,
    CompanyListingEntity? initialCompany,
  }) : super(
         CompanyDetailState(companyId: companyId, company: initialCompany),
       ) {
    on<CompanyDetailFetchRequested>(_onFetchRequested);
    on<CompanyDetailApplyRequested>(_onApplyRequested);
  }

  final GetCompanyDetailUseCase getCompanyDetailUseCase;
  final GetCandidateProfileUseCase getCandidateProfileUseCase;
  final ApplyToCompanyUseCase applyToCompanyUseCase;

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

  void applyToCompany({String? notes}) {
    if (isClosed) return;
    add(CompanyDetailEvent.applyRequested(notes: notes));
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

      final companyFuture = getCompanyDetailUseCase(
        state.companyId,
        cancelToken: cancelToken,
      );
      final profileFuture = getCandidateProfileUseCase(cancelToken: cancelToken);

      final companyResult = await companyFuture;
      final profileResult = await profileFuture;

      if (isClosed || generation != _requestGeneration) return;

      var nextCanApply = state.canApply;
      var nextApprovalStatus = state.candidateApprovalStatus;
      var nextRejectionReason = state.candidateRejectionReason;

      profileResult.fold((_) {}, (profile) {
        nextCanApply = profile.isEligibleToApply;
        nextApprovalStatus = profile.status;
        nextRejectionReason = profile.rejectionReason;
      });

      companyResult.fold(
        (failure) {
          if (failure.serverException is CancelledException) return;
          emit(
            state.copyWith(
              status: CompanyDetailStatus.failure,
              errorMessage: failure.serverException.message,
              canApply: nextCanApply,
              candidateApprovalStatus: nextApprovalStatus,
              candidateRejectionReason: nextRejectionReason,
            ),
          );
        },
        (detailedCompany) => emit(
          state.copyWith(
            status: CompanyDetailStatus.success,
            company: detailedCompany,
            errorMessage: null,
            canApply: nextCanApply,
            candidateApprovalStatus: nextApprovalStatus,
            candidateRejectionReason: nextRejectionReason,
          ),
        ),
      );
    } finally {
      final completer = event.completion;
      if (completer != null && !completer.isCompleted) completer.complete();
    }
  }

  Future<void> _onApplyRequested(
    CompanyDetailApplyRequested event,
    Emitter<CompanyDetailState> emit,
  ) async {
    if (isClosed ||
        state.isApplying ||
        !state.canApply ||
        (state.company?.hasApplied ?? false)) {
      return;
    }

    emit(
      state.copyWith(
        isApplying: true,
        applySuccess: false,
        applyErrorMessage: null,
      ),
    );

    final result = await applyToCompanyUseCase(
      state.companyId,
      notes: event.notes,
    );

    if (isClosed) return;

    result.fold(
      (failure) {
        final isConflict = failure.serverException is ConflictException;
        emit(
          state.copyWith(
            isApplying: false,
            applySuccess: false,
            applyErrorMessage: failure.serverException.message,
            company: isConflict
                ? state.company?.copyWith(hasApplied: true)
                : state.company,
          ),
        );
      },
      (_) {
        emit(
          state.copyWith(
            isApplying: false,
            applySuccess: true,
            applyErrorMessage: null,
            company: state.company?.copyWith(hasApplied: true),
          ),
        );
      },
    );
  }

  @override
  Future<void> close() {
    _cancelInFlight();
    return super.close();
  }
}
