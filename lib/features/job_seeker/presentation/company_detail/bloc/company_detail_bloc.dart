import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:m_kemet/core/network/internet_connection_service.dart';
import 'package:m_kemet/core/network/request_cancellation.dart';
import 'package:m_kemet/features/job_seeker/domain/entities/companies/company_listing_entity.dart';
import 'package:m_kemet/features/job_seeker/domain/entities/shared/job_seeker_failure.dart';
import 'package:m_kemet/features/job_seeker/domain/usecases/companies/apply_to_company_usecase.dart';
import 'package:m_kemet/features/job_seeker/domain/usecases/companies/get_company_detail_usecase.dart';
import 'package:m_kemet/features/job_seeker/domain/usecases/profile/get_candidate_profile_usecase.dart';
import 'package:m_kemet/features/job_seeker/presentation/company_detail/bloc/company_detail_event.dart';
import 'package:m_kemet/features/job_seeker/presentation/company_detail/bloc/company_detail_state.dart';

class CompanyDetailBloc
    extends Bloc<CompanyDetailEvent, CompanyDetailState> {
  CompanyDetailBloc({
    required this.getCompanyDetailUseCase,
    required this.getCandidateProfileUseCase,
    required this.applyToCompanyUseCase,
    required this.internetConnectionService,
    required int companyId,
    CompanyListingEntity? initialCompany,
  }) : super(
         CompanyDetailState(companyId: companyId, company: initialCompany),
       ) {
    on<CompanyDetailFetchRequested>(_onFetchRequested);
    on<CompanyDetailApplyRequested>(_onApplyRequested);

    _connectivitySub = internetConnectionService.connectivityRestoredStream
        .listen((_) {
          if (isClosed || state.status == CompanyDetailStatus.loading) return;
          add(const CompanyDetailEvent.fetchRequested(isRefresh: true));
        });
  }

  final GetCompanyDetailUseCase getCompanyDetailUseCase;
  final GetCandidateProfileUseCase getCandidateProfileUseCase;
  final ApplyToCompanyUseCase applyToCompanyUseCase;
  final IInternetConnectionService internetConnectionService;

  StreamSubscription<void>? _connectivitySub;
  int _requestGeneration = 0;
  RequestCancellation? _cancellation;

  void _cancelInFlight() {
    _cancellation?.cancel('superseded');
    _cancellation = null;
  }

  /// Awaitable so `RefreshIndicator.onRefresh` always completes even if skipped.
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
      final cancellation = _cancellation = RequestCancellation();

      if (!event.isRefresh || state.company == null) {
        emit(
          state.copyWith(
            status: CompanyDetailStatus.loading,
            failure: null,
          ),
        );
      }

      final companyFuture = getCompanyDetailUseCase(
        GetCompanyDetailParams(
          companyId: state.companyId,
          cancellation: cancellation,
        ),
      );
      final profileFuture = getCandidateProfileUseCase(
        GetCandidateProfileParams(cancellation: cancellation),
      );

      final companyResult = await companyFuture;
      final profileResult = await profileFuture;

      if (isClosed || emit.isDone || generation != _requestGeneration) return;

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
          if (failure is CancelledJobSeekerFailure) return;
          emit(
            state.copyWith(
              status: CompanyDetailStatus.failure,
              failure: failure,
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
            failure: null,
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
        applyFailure: null,
      ),
    );

    final result = await applyToCompanyUseCase(
      ApplyToCompanyParams(companyId: state.companyId, notes: event.notes),
    );

    if (isClosed || emit.isDone) return;

    result.fold(
      (failure) {
        final isConflict = failure is ConflictJobSeekerFailure;
        emit(
          state.copyWith(
            isApplying: false,
            applySuccess: false,
            applyFailure: failure,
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
            applyFailure: null,
            company: state.company?.copyWith(hasApplied: true),
          ),
        );
      },
    );
  }

  @override
  Future<void> close() async {
    _cancelInFlight();
    await _connectivitySub?.cancel();
    _connectivitySub = null;
    await super.close();
  }
}
