import 'dart:async';

import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:m_kemet/core/network/request_cancellation.dart';
import 'package:m_kemet/features/company/domain/entities/requests/company_contact_request_entity.dart';
import 'package:m_kemet/features/company/domain/entities/shared/company_failure.dart';
import 'package:m_kemet/features/company/domain/repositories/candidate_repository.dart';
import 'package:m_kemet/features/company/domain/usecases/candidate_detail/get_candidate_detail_usecase.dart';
import 'package:m_kemet/features/company/domain/usecases/candidate_detail/send_contact_request_usecase.dart';
import 'package:m_kemet/features/company/domain/usecases/requests/get_company_contact_requests_usecase.dart';
import 'package:m_kemet/features/company/presentation/candidate_detail/bloc/candidate_detail_event.dart';
import 'package:m_kemet/features/company/presentation/candidate_detail/bloc/candidate_detail_state.dart';
import 'package:m_kemet/features/company/presentation/requests/bloc/company_requests_bloc.dart';
import 'package:m_kemet/features/company/presentation/requests/bloc/company_requests_event.dart';
import 'package:m_kemet/shared/domain/entities/candidate_entity.dart';

class CandidateDetailBloc
    extends Bloc<CandidateDetailEvent, CandidateDetailState> {
  CandidateDetailBloc({
    required this.getCandidateDetailUseCase,
    required this.sendContactRequestUseCase,
    required this.getCompanyContactRequestsUseCase,
    required this.candidateRepository,
    required CandidateEntity initialCandidate,
    this.companyRequestsBloc,
    bool initialIsBookmarked = false,
  }) : super(
         CandidateDetailState(
           candidate: initialCandidate.copyWith(isSaved: initialIsBookmarked),
           isContactRequestSent: _checkInitiallyRequested(
             candidateRepository,
             initialCandidate,
           ),
           contactRequestStatusLabel: _getInitialStatusLabel(
             candidateRepository,
             initialCandidate,
           ),
         ),
       ) {
    on<CandidateDetailFetchRequested>(_onFetchRequested);
    on<CandidateDetailContactRequestSent>(
      _onContactRequestSent,
      transformer: droppable(),
    );
    on<CandidateDetailBookmarkToggled>(_onBookmarkToggled);
    on<CandidateDetailBookmarkSynced>(_onBookmarkSynced);
  }

  final GetCandidateDetailUseCase getCandidateDetailUseCase;
  final SendContactRequestUseCase sendContactRequestUseCase;
  final GetCompanyContactRequestsUseCase getCompanyContactRequestsUseCase;
  final CandidateRepository candidateRepository;
  final CompanyRequestsBloc? companyRequestsBloc;
  RequestCancellation? _activeCancellation;

  // ─── Helpers ─────────────────────────────────────────────────────────────

  static bool _checkInitiallyRequested(
    CandidateRepository repository,
    CandidateEntity candidate,
  ) =>
      repository.isCandidateContactRequested(candidate.id) ||
      (candidate.userId != null &&
          repository.isCandidateContactRequested('${candidate.userId}')) ||
      candidate.isContactRequested;

  static String? _getInitialStatusLabel(
    CandidateRepository repository,
    CandidateEntity candidate,
  ) =>
      repository.getCachedContactStatus(candidate.id) ??
      (candidate.userId != null
          ? repository.getCachedContactStatus('${candidate.userId}')
          : null) ??
      (candidate.isContactRequested &&
              candidate.contactRequestStatus.isNotEmpty
          ? candidate.contactRequestStatus
          : null);

  bool _isLocallyRequested(
    CandidateEntity candidate,
    CandidateEntity detailedCandidate,
  ) =>
      candidateRepository.isCandidateContactRequested(candidate.id) ||
      (candidate.userId != null &&
          candidateRepository.isCandidateContactRequested(
            '${candidate.userId}',
          )) ||
      (detailedCandidate.userId != null &&
          candidateRepository.isCandidateContactRequested(
            '${detailedCandidate.userId}',
          ));

  Future<void> _saveAllCandidateCache(
    CandidateEntity candidate,
    String label,
  ) async {
    await candidateRepository.cacheCandidateContactRequest(candidate.id, label);
    if (candidate.userId != null) {
      await candidateRepository.cacheCandidateContactRequest(
        '${candidate.userId}',
        label,
      );
    }
  }

  Future<void> _clearAllCandidateCache(CandidateEntity candidate) async {
    await candidateRepository.clearCandidateContactRequestCache(candidate.id);
    if (candidate.userId != null) {
      await candidateRepository.clearCandidateContactRequestCache(
        '${candidate.userId}',
      );
    }
  }

  bool _isRejectedStatus(String raw) {
    final normalized = raw.toLowerCase();
    return normalized == 'rejected' ||
        normalized == 'refused' ||
        normalized == 'declined' ||
        normalized.contains('مرفوض');
  }

  // ─── Handlers ────────────────────────────────────────────────────────────

  Future<void> _onFetchRequested(
    CandidateDetailFetchRequested event,
    Emitter<CandidateDetailState> emit,
  ) async {
    if (isClosed || emit.isDone) return;

    _activeCancellation?.cancel();
    final cancellation = RequestCancellation();
    _activeCancellation = cancellation;

    emit(
      state.copyWith(
        status: CandidateDetailStatus.loading,
        failure: null,
      ),
    );

    final result = await getCandidateDetailUseCase(
      state.candidate.id,
      cancellation: cancellation,
    );
    if (isClosed || emit.isDone) return;

    await result.fold(
      (failure) async {
        if (isClosed || emit.isDone || failure is CancelledCompanyFailure) {
          return;
        }
        emit(
          state.copyWith(
            status: CandidateDetailStatus.failure,
            failure: failure,
          ),
        );
      },
      (detailedCandidate) async {
        final wasLocallyRequested = _isLocallyRequested(
          state.candidate,
          detailedCandidate,
        );

        if (_isRejectedStatus(detailedCandidate.contactRequestStatus)) {
          await _clearAllCandidateCache(detailedCandidate);
          if (isClosed || emit.isDone) return;
          emit(
            state.copyWith(
              status: CandidateDetailStatus.success,
              candidate: detailedCandidate.copyWith(
                isSaved: state.candidate.isSaved,
              ),
              isContactRequestSent: false,
              failure: null,
            ),
          );
          return;
        }

        try {
          final requestsResult = await getCompanyContactRequestsUseCase(
            cancellation: cancellation,
          );
          if (isClosed || emit.isDone) return;

          var handledFromRequests = false;
          CompanyContactRequestEntity? matchingReq;

          requestsResult.fold((_) {}, (requests) {
            handledFromRequests = true;
            for (final r in requests) {
              if (r.candidate != null &&
                  r.candidate!.id == state.candidate.id) {
                matchingReq = r;
                break;
              }
              if (r.candidate != null &&
                  state.candidate.userId != null &&
                  r.candidate!.userId == state.candidate.userId) {
                matchingReq = r;
                break;
              }
            }

            if (matchingReq != null) {
              if (_isRejectedStatus(matchingReq!.status)) {
                unawaited(_clearAllCandidateCache(detailedCandidate));
                emit(
                  state.copyWith(
                    status: CandidateDetailStatus.success,
                    candidate: detailedCandidate.copyWith(
                      isSaved: state.candidate.isSaved,
                    ),
                    isContactRequestSent: false,
                    failure: null,
                  ),
                );
              } else {
                final label = matchingReq!.statusLabel.isNotEmpty
                    ? matchingReq!.statusLabel
                    : (detailedCandidate.contactRequestStatus.isNotEmpty
                          ? detailedCandidate.contactRequestStatus
                          : null);
                if (label != null) {
                  unawaited(_saveAllCandidateCache(detailedCandidate, label));
                } else {
                  unawaited(_saveAllCandidateCache(detailedCandidate, ''));
                }
                emit(
                  state.copyWith(
                    status: CandidateDetailStatus.success,
                    candidate: detailedCandidate.copyWith(
                      isSaved: state.candidate.isSaved,
                    ),
                    isContactRequestSent: true,
                    contactRequestStatusLabel: label,
                    failure: null,
                  ),
                );
              }
            } else {
              if (state.isContactRequestSent || state.isSendingContactRequest) {
                emit(
                  state.copyWith(
                    status: CandidateDetailStatus.success,
                    candidate: detailedCandidate.copyWith(
                      isSaved: state.candidate.isSaved,
                    ),
                    failure: null,
                  ),
                );
                return;
              }
              if (wasLocallyRequested) {
                unawaited(_clearAllCandidateCache(detailedCandidate));
              }
              emit(
                state.copyWith(
                  status: CandidateDetailStatus.success,
                  candidate: detailedCandidate.copyWith(
                    isSaved: state.candidate.isSaved,
                  ),
                  isContactRequestSent: false,
                  failure: null,
                ),
              );
            }
          });
          if (handledFromRequests) return;
        } on Object catch (_) {}

        if (isClosed || emit.isDone) return;
        final isRequested =
            wasLocallyRequested ||
            detailedCandidate.isContactRequested ||
            state.candidate.isContactRequested;
        final label =
            candidateRepository.getCachedContactStatus(state.candidate.id) ??
            candidateRepository.getCachedContactStatus(detailedCandidate.id) ??
            (detailedCandidate.contactRequestStatus.isNotEmpty
                ? detailedCandidate.contactRequestStatus
                : state.contactRequestStatusLabel);

        emit(
          state.copyWith(
            status: CandidateDetailStatus.success,
            candidate: detailedCandidate.copyWith(
              isSaved: state.candidate.isSaved,
            ),
            isContactRequestSent: isRequested,
            contactRequestStatusLabel: isRequested ? label : null,
            failure: null,
          ),
        );
      },
    );

    if (identical(_activeCancellation, cancellation)) {
      _activeCancellation = null;
    }
  }

  Future<void> _onContactRequestSent(
    CandidateDetailContactRequestSent event,
    Emitter<CandidateDetailState> emit,
  ) async {
    if (isClosed || emit.isDone) return;
    if (state.isSendingContactRequest || state.isContactRequestSent) {
      return;
    }

    emit(state.copyWith(isSendingContactRequest: true, failure: null));

    final result = await sendContactRequestUseCase(state.candidate.id);
    if (isClosed || emit.isDone) return;

    await result.fold(
      (failure) async {
        if (isClosed || emit.isDone) return;
        if (failure is CancelledCompanyFailure) {
          emit(state.copyWith(isSendingContactRequest: false));
          return;
        }
        emit(
          state.copyWith(
            isSendingContactRequest: false,
            failure: failure,
          ),
        );
      },
      (response) async {
        final statusLabel = response.statusLabel;
        await _saveAllCandidateCache(state.candidate, statusLabel ?? '');

        companyRequestsBloc?.add(
          const CompanyRequestsEvent.fetchRequested(isRefresh: true),
        );

        if (isClosed || emit.isDone) return;
        emit(
          state.copyWith(
            isSendingContactRequest: false,
            isContactRequestSent: true,
            contactRequestMessage: response.message,
            contactRequestStatusLabel: statusLabel,
            failure: null,
          ),
        );
      },
    );
  }

  void _onBookmarkToggled(
    CandidateDetailBookmarkToggled event,
    Emitter<CandidateDetailState> emit,
  ) {
    if (isClosed || emit.isDone) return;
    emit(
      state.copyWith(
        candidate: state.candidate.copyWith(isSaved: !state.candidate.isSaved),
      ),
    );
  }

  void _onBookmarkSynced(
    CandidateDetailBookmarkSynced event,
    Emitter<CandidateDetailState> emit,
  ) {
    if (isClosed || emit.isDone) return;
    if (state.candidate.isSaved != event.isSaved) {
      emit(
        state.copyWith(
          candidate: state.candidate.copyWith(isSaved: event.isSaved),
        ),
      );
    }
  }

  @override
  Future<void> close() {
    _activeCancellation?.cancel();
    _activeCancellation = null;
    return super.close();
  }
}
