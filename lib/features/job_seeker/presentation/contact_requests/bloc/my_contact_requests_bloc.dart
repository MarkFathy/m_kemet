import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:m_kemet/core/network/internet_connection_service.dart';
import 'package:m_kemet/features/job_seeker/domain/usecases/contact_requests/get_my_contact_requests_usecase.dart';
import 'package:m_kemet/features/job_seeker/presentation/contact_requests/bloc/my_contact_requests_event.dart';
import 'package:m_kemet/features/job_seeker/presentation/contact_requests/bloc/my_contact_requests_state.dart';

class MyContactRequestsBloc
    extends Bloc<MyContactRequestsEvent, MyContactRequestsState> {
  final GetMyContactRequestsUseCase getMyContactRequestsUseCase;
  final IInternetConnectionService internetConnectionService;

  StreamSubscription<void>? _connectivitySub;

  MyContactRequestsBloc({
    required this.getMyContactRequestsUseCase,
    required this.internetConnectionService,
  }) : super(const MyContactRequestsState()) {
    on<MyContactRequestsFetchRequested>(_onFetchRequested);
    _connectivitySub = internetConnectionService.connectivityRestoredStream
        .listen((_) {
          if (isClosed || state.status == MyContactRequestsStatus.loading) {
            return;
          }
          add(const MyContactRequestsEvent.fetchRequested(isRefresh: true));
        });
  }

  Future<void> fetch({bool isRefresh = false}) {
    if (isClosed) return Future<void>.value();
    final completer = Completer<void>();
    add(
      MyContactRequestsEvent.fetchRequested(
        isRefresh: isRefresh,
        completion: completer,
      ),
    );
    return completer.future;
  }

  Future<void> _onFetchRequested(
    MyContactRequestsFetchRequested event,
    Emitter<MyContactRequestsState> emit,
  ) async {
    try {
      if (isClosed) return;
      if (!event.isRefresh || state.requests.isEmpty) {
        emit(
          state.copyWith(
            status: MyContactRequestsStatus.loading,
            failure: null,
          ),
        );
      }

      final result = await getMyContactRequestsUseCase();
      if (isClosed || emit.isDone) return;

      result.fold(
        (failure) => emit(
          state.copyWith(
            status: MyContactRequestsStatus.failure,
            failure: failure,
          ),
        ),
        (requests) => emit(
          state.copyWith(
            status: MyContactRequestsStatus.success,
            requests: requests,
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

  @override
  Future<void> close() async {
    await _connectivitySub?.cancel();
    _connectivitySub = null;
    await super.close();
  }
}
