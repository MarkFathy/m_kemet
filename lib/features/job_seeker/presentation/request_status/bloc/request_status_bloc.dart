import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:m_kemet/core/network/internet_connection_service.dart';
import 'package:m_kemet/core/network/request_cancellation.dart';
import 'package:m_kemet/core/services/session_manager.dart';
import 'package:m_kemet/features/job_seeker/domain/entities/contact_requests/request_approval_status.dart';
import 'package:m_kemet/features/job_seeker/domain/entities/shared/job_seeker_failure.dart';
import 'package:m_kemet/features/job_seeker/domain/usecases/profile/get_candidate_profile_usecase.dart';
import 'package:m_kemet/features/job_seeker/presentation/request_status/bloc/request_status_event.dart';
import 'package:m_kemet/features/job_seeker/presentation/request_status/bloc/request_status_state.dart';

class RequestStatusBloc
    extends Bloc<RequestStatusEvent, RequestStatusState> {
  final GetCandidateProfileUseCase getCandidateProfileUseCase;
  final IInternetConnectionService internetConnectionService;

  StreamSubscription<void>? _connectivitySub;
  RequestCancellation? _cancellation;

  RequestStatusBloc({
    required this.getCandidateProfileUseCase,
    required this.internetConnectionService,
    RequestApprovalStatus initialStatus = RequestApprovalStatus.pending,
  }) : super(RequestStatusState(approvalStatus: initialStatus)) {
    on<RequestStatusFetchRequested>(_onFetchRequested);
    on<RequestStatusResubmitRequested>(_onResubmitRequested);
    _connectivitySub = internetConnectionService.connectivityRestoredStream
        .listen((_) {
          if (isClosed || state.status == RequestStatusLoadStatus.loading) {
            return;
          }
          add(const RequestStatusEvent.fetchRequested());
        });
  }

  Future<void> fetch() {
    if (isClosed) return Future<void>.value();
    final completer = Completer<void>();
    add(RequestStatusEvent.fetchRequested(completion: completer));
    return completer.future;
  }

  Future<void> _onFetchRequested(
    RequestStatusFetchRequested event,
    Emitter<RequestStatusState> emit,
  ) async {
    try {
      if (isClosed) return;
      _cancellation?.cancel('superseded');
      final cancellation = _cancellation = RequestCancellation();

      emit(
        state.copyWith(
          status: RequestStatusLoadStatus.loading,
          failure: null,
        ),
      );

      final result = await getCandidateProfileUseCase(
        GetCandidateProfileParams(cancellation: cancellation),
      );
      if (isClosed || emit.isDone || cancellation != _cancellation) return;

      result.fold(
        (failure) {
          if (failure is CancelledJobSeekerFailure) return;
          emit(
            state.copyWith(
              status: RequestStatusLoadStatus.failure,
              failure: failure,
            ),
          );
        },
        (profile) => emit(
          state.copyWith(
            status: RequestStatusLoadStatus.success,
            requestId: profile.id,
            documents: profile.documents,
            approvalStatus: profile.approvalStatus,
            failure: null,
          ),
        ),
      );
    } finally {
      final completer = event.completion;
      if (completer != null && !completer.isCompleted) {
        completer.complete();
      }
    }
  }

  Future<void> _onResubmitRequested(
    RequestStatusResubmitRequested event,
    Emitter<RequestStatusState> emit,
  ) async {
    await SessionManager.setJobSeekerProfileCompleted(false);
    if (!isClosed && !emit.isDone) {
      emit(state.copyWith(shouldNavigateToSetup: true));
    }
  }

  @override
  Future<void> close() async {
    _cancellation?.cancel('bloc closed');
    await _connectivitySub?.cancel();
    _connectivitySub = null;
    await super.close();
  }
}
