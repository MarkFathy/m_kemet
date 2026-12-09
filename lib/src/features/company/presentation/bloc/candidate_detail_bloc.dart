import 'dart:async';

import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:m_kemet/src/features/company/data/datasources/candidate_local_data_source.dart';
import 'package:m_kemet/src/features/company/data/models/company_contact_request_model.dart';
import 'package:m_kemet/src/features/company/domain/entities/candidate_entity.dart';
import 'package:m_kemet/src/features/company/domain/usecases/get_candidate_detail_usecase.dart';
import 'package:m_kemet/src/features/company/domain/usecases/get_company_contact_requests_usecase.dart';
import 'package:m_kemet/src/features/company/domain/usecases/send_contact_request_usecase.dart';
import 'package:m_kemet/src/features/company/presentation/bloc/candidate_detail_event.dart';
import 'package:m_kemet/src/features/company/presentation/bloc/candidate_detail_state.dart';
import 'package:m_kemet/src/features/company/presentation/bloc/company_requests_bloc.dart';
import 'package:m_kemet/src/features/company/presentation/bloc/company_requests_event.dart';

class CandidateDetailBloc
    extends Bloc<CandidateDetailEvent, CandidateDetailState> {
  CandidateDetailBloc({
    required this.getCandidateDetailUseCase,
    required this.sendContactRequestUseCase,
    required this.getCompanyContactRequestsUseCase,
    required this.localDataSource,
    required CandidateEntity initialCandidate,
    this.companyRequestsBloc,
    bool initialIsBookmarked = false,
  }) : super(
         CandidateDetailState(
           candidate: initialCandidate.copyWith(isSaved: initialIsBookmarked),
           isContactRequestSent: _checkInitiallyRequested(
             localDataSource,
             initialCandidate,
           ),
           contactRequestStatusLabel: _getInitialStatusLabel(
             localDataSource,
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
  final CandidateLocalDataSource localDataSource;
  final CompanyRequestsBloc? companyRequestsBloc;

  // ─── Public facades (keep UI call sites stable) ──────────────────────────

  void fetchCandidateDetail() => add(const CandidateDetailFetchRequested());

  void sendContactRequest() => add(const CandidateDetailContactRequestSent());

  void toggleBookmarkLocally() => add(const CandidateDetailBookmarkToggled());

  void syncBookmarkState({required bool isSaved}) =>
      add(CandidateDetailBookmarkSynced(isSaved));

  // ─── Helpers ─────────────────────────────────────────────────────────────

  static bool _checkInitiallyRequested(
    CandidateLocalDataSource dataSource,
    CandidateEntity candidate,
  ) =>
      dataSource.isCandidateContactRequested(candidate.id) ||
      (candidate.userId != null &&
          dataSource.isCandidateContactRequested('${candidate.userId}')) ||
      dataSource.isCandidateContactRequested(candidate.name) ||
      candidate.isContactRequested;

  static String? _getInitialStatusLabel(
    CandidateLocalDataSource dataSource,
    CandidateEntity candidate,
  ) =>
      dataSource.getCachedContactStatus(candidate.id) ??
      dataSource.getCachedContactStatus(candidate.name) ??
      (candidate.isContactRequested ? candidate.contactRequestStatus : null);

  static String _normalizeArabic(String text) => text
      .trim()
      .toLowerCase()
      .replaceAll('أ', 'ا')
      .replaceAll('إ', 'ا')
      .replaceAll('آ', 'ا')
      .replaceAll('ة', 'ه')
      .replaceAll('ى', 'ي')
      .replaceAll('ـ', '')
      .replaceAll(RegExp(r'\s+'), ' ');

  bool _isLocallyRequested(
    CandidateEntity candidate,
    CandidateEntity detailedCandidate,
  ) =>
      localDataSource.isCandidateContactRequested(candidate.id) ||
      (candidate.userId != null &&
          localDataSource.isCandidateContactRequested('${candidate.userId}')) ||
      localDataSource.isCandidateContactRequested(candidate.name) ||
      localDataSource.isCandidateContactRequested(detailedCandidate.name);

  Future<void> _saveAllCandidateCache(
    CandidateEntity candidate,
    String label,
  ) async {
    await localDataSource.cacheCandidateContactRequest(candidate.id, label);
    await localDataSource.cacheCandidateContactRequest(
      state.candidate.name,
      label,
    );
    await localDataSource.cacheCandidateContactRequest(candidate.name, label);
    if (candidate.userId != null) {
      await localDataSource.cacheCandidateContactRequest(
        '${candidate.userId}',
        label,
      );
    }
  }

  Future<void> _clearAllCandidateCache(CandidateEntity candidate) async {
    await localDataSource.clearCandidateContactRequestCache(candidate.id);
    await localDataSource.clearCandidateContactRequestCache(
      state.candidate.name,
    );
    await localDataSource.clearCandidateContactRequestCache(candidate.name);
    if (candidate.userId != null) {
      await localDataSource.clearCandidateContactRequestCache(
        '${candidate.userId}',
      );
    }
  }

  // ─── Handlers ────────────────────────────────────────────────────────────

  Future<void> _onFetchRequested(
    CandidateDetailFetchRequested event,
    Emitter<CandidateDetailState> emit,
  ) async {
    if (isClosed) return;
    emit(state.copyWith(status: CandidateDetailStatus.loading));

    final result = await getCandidateDetailUseCase(state.candidate.id);
    if (isClosed) return;

    await result.fold(
      (failure) async {
        if (isClosed) return;
        emit(
          state.copyWith(
            status: CandidateDetailStatus.failure,
            errorMessage: failure.serverException.message,
          ),
        );
      },
      (detailedCandidate) async {
        final wasLocallyRequested = _isLocallyRequested(
          state.candidate,
          detailedCandidate,
        );

        final status = detailedCandidate.contactRequestStatus.toLowerCase();
        final isDetailRejected =
            status == 'rejected' ||
            status == 'refused' ||
            status == 'declined' ||
            status.contains('مرفوض');

        if (isDetailRejected) {
          await _clearAllCandidateCache(detailedCandidate);
          if (isClosed) return;
          emit(
            state.copyWith(
              status: CandidateDetailStatus.success,
              candidate: detailedCandidate.copyWith(
                isSaved: state.candidate.isSaved,
              ),
              isContactRequestSent: false,
            ),
          );
          return;
        }

        try {
          final requestsResult = await getCompanyContactRequestsUseCase();
          if (isClosed) return;

          var handledFromRequests = false;
          CompanyContactRequestModel? matchingReq;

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
              if ('${r.id}' == state.candidate.id) {
                matchingReq = r;
                break;
              }
              if (_normalizeArabic(r.name) ==
                      _normalizeArabic(detailedCandidate.name) ||
                  _normalizeArabic(r.name) ==
                      _normalizeArabic(state.candidate.name)) {
                matchingReq = r;
                break;
              }
            }

            if (matchingReq != null) {
              final reqStatus = matchingReq!.status.toLowerCase();
              final isReqRejected =
                  reqStatus == 'rejected' ||
                  reqStatus == 'refused' ||
                  reqStatus == 'declined' ||
                  reqStatus.contains('مرفوض');

              if (isReqRejected) {
                unawaited(_clearAllCandidateCache(detailedCandidate));
                emit(
                  state.copyWith(
                    status: CandidateDetailStatus.success,
                    candidate: detailedCandidate.copyWith(
                      isSaved: state.candidate.isSaved,
                    ),
                    isContactRequestSent: false,
                  ),
                );
              } else {
                final label = matchingReq!.statusLabel.isNotEmpty
                    ? matchingReq!.statusLabel
                    : (detailedCandidate.contactRequestStatus.isNotEmpty
                          ? detailedCandidate.contactRequestStatus
                          : 'طلب تواصل قيد الانتظار');
                unawaited(_saveAllCandidateCache(detailedCandidate, label));
                emit(
                  state.copyWith(
                    status: CandidateDetailStatus.success,
                    candidate: detailedCandidate.copyWith(
                      isSaved: state.candidate.isSaved,
                    ),
                    isContactRequestSent: true,
                    contactRequestStatusLabel: label,
                  ),
                );
              }
            } else {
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
                ),
              );
            }
          });
          if (handledFromRequests) return;
        } on Object catch (_) {}

        if (isClosed) return;
        final isRequested =
            wasLocallyRequested ||
            detailedCandidate.isContactRequested ||
            state.candidate.isContactRequested;
        final label =
            localDataSource.getCachedContactStatus(state.candidate.id) ??
            localDataSource.getCachedContactStatus(detailedCandidate.id) ??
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
          ),
        );
      },
    );
  }

  Future<void> _onContactRequestSent(
    CandidateDetailContactRequestSent event,
    Emitter<CandidateDetailState> emit,
  ) async {
    if (isClosed) return;
    if (state.isSendingContactRequest || state.isContactRequestSent) {
      return;
    }

    emit(state.copyWith(isSendingContactRequest: true));

    final result = await sendContactRequestUseCase(state.candidate.id);
    if (isClosed) return;

    await result.fold(
      (failure) async {
        if (isClosed) return;
        emit(
          state.copyWith(
            isSendingContactRequest: false,
            errorMessage: failure.serverException.message,
          ),
        );
      },
      (data) async {
        final message = data['message']?.toString();
        var statusLabel = 'طلب تواصل قيد الانتظار';
        final payload = data['data'];
        if (payload is Map<String, dynamic>) {
          final application = payload['application'];
          if (application is Map<String, dynamic> &&
              application['status_label'] != null) {
            statusLabel = application['status_label'].toString();
          }
        }

        await _saveAllCandidateCache(state.candidate, statusLabel);

        companyRequestsBloc?.add(
          const CompanyRequestsFetchRequested(isRefresh: true),
        );

        if (isClosed) return;
        emit(
          state.copyWith(
            isSendingContactRequest: false,
            isContactRequestSent: true,
            contactRequestMessage: message,
            contactRequestStatusLabel: statusLabel,
          ),
        );
      },
    );
  }

  void _onBookmarkToggled(
    CandidateDetailBookmarkToggled event,
    Emitter<CandidateDetailState> emit,
  ) {
    if (isClosed) return;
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
    if (isClosed) return;
    if (state.candidate.isSaved != event.isSaved) {
      emit(
        state.copyWith(
          candidate: state.candidate.copyWith(isSaved: event.isSaved),
        ),
      );
    }
  }
}
