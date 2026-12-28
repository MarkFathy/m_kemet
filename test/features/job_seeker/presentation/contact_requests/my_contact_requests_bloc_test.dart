import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:m_kemet/core/network/internet_connection_service.dart';
import 'package:m_kemet/features/job_seeker/domain/entities/contact_requests/contact_request_entity.dart';
import 'package:m_kemet/features/job_seeker/domain/entities/shared/job_seeker_failure.dart';
import 'package:m_kemet/features/job_seeker/domain/usecases/contact_requests/get_my_contact_requests_usecase.dart';
import 'package:m_kemet/features/job_seeker/presentation/contact_requests/bloc/my_contact_requests_bloc.dart';
import 'package:m_kemet/features/job_seeker/presentation/contact_requests/bloc/my_contact_requests_event.dart';
import 'package:m_kemet/features/job_seeker/presentation/contact_requests/bloc/my_contact_requests_state.dart';
import 'package:mocktail/mocktail.dart';

class _MockGetMyContactRequests extends Mock
    implements GetMyContactRequestsUseCase {}

class _MockInternetService extends Mock implements IInternetConnectionService {}

void main() {
  late _MockGetMyContactRequests useCase;
  late _MockInternetService internetService;
  late StreamController<void> reconnectController;

  const request = ContactRequestEntity(id: 1, employerName: 'Sample Corp');

  setUp(() {
    useCase = _MockGetMyContactRequests();
    internetService = _MockInternetService();
    reconnectController = StreamController<void>.broadcast();
    when(
      () => internetService.connectivityRestoredStream,
    ).thenAnswer((_) => reconnectController.stream);
  });

  tearDown(() async => reconnectController.close());

  blocTest<MyContactRequestsBloc, MyContactRequestsState>(
    'emits loading then success on fetchRequested',
    build: () {
      when(useCase.call).thenAnswer((_) async => const Right([request]));
      return MyContactRequestsBloc(
        getMyContactRequestsUseCase: useCase,
        internetConnectionService: internetService,
      );
    },
    act: (bloc) => bloc.add(const MyContactRequestsEvent.fetchRequested()),
    expect: () => [
      const MyContactRequestsState(status: MyContactRequestsStatus.loading),
      const MyContactRequestsState(
        status: MyContactRequestsStatus.success,
        requests: [request],
      ),
    ],
  );

  blocTest<MyContactRequestsBloc, MyContactRequestsState>(
    'emits typed failure on error',
    build: () {
      when(useCase.call).thenAnswer(
        (_) async => const Left(JobSeekerFailure.network()),
      );
      return MyContactRequestsBloc(
        getMyContactRequestsUseCase: useCase,
        internetConnectionService: internetService,
      );
    },
    act: (bloc) => bloc.add(const MyContactRequestsEvent.fetchRequested()),
    expect: () => [
      const MyContactRequestsState(status: MyContactRequestsStatus.loading),
      const MyContactRequestsState(
        status: MyContactRequestsStatus.failure,
        failure: JobSeekerFailure.network(),
      ),
    ],
  );

  test('connectivity restore refetches when idle, skips while loading, and close cancels subscription', () async {
    final gate = Completer<void>();
    var calls = 0;
    when(useCase.call).thenAnswer((_) async {
      calls++;
      if (calls == 1) await gate.future;
      return const Right([request]);
    });

    final bloc = MyContactRequestsBloc(
      getMyContactRequestsUseCase: useCase,
      internetConnectionService: internetService,
    );

    final firstFetch = bloc.fetch();
    await Future<void>.delayed(Duration.zero);
    // Duplicate-fetch guard while loading.
    reconnectController.add(null);
    await Future<void>.delayed(Duration.zero);
    expect(calls, 1);

    gate.complete();
    await firstFetch;

    // Now idle -> reconnect triggers refetch.
    reconnectController.add(null);
    await Future<void>.delayed(Duration.zero);
    expect(calls, 2);

    await bloc.close();
    reconnectController.add(null);
    await Future<void>.delayed(Duration.zero);
    expect(calls, 2);
  });
}
