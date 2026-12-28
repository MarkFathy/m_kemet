import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:m_kemet/core/network/internet_connection_service.dart';
import 'package:m_kemet/features/job_seeker/domain/entities/contact_requests/request_approval_status.dart';
import 'package:m_kemet/features/job_seeker/domain/entities/profile/candidate_profile_detail_entity.dart';
import 'package:m_kemet/features/job_seeker/domain/entities/shared/job_seeker_failure.dart';
import 'package:m_kemet/features/job_seeker/domain/usecases/profile/get_candidate_profile_usecase.dart';
import 'package:m_kemet/features/job_seeker/presentation/request_status/bloc/request_status_bloc.dart';
import 'package:m_kemet/features/job_seeker/presentation/request_status/bloc/request_status_event.dart';
import 'package:m_kemet/features/job_seeker/presentation/request_status/bloc/request_status_state.dart';
import 'package:mocktail/mocktail.dart';

class _MockGetProfile extends Mock implements GetCandidateProfileUseCase {}

class _MockInternetService extends Mock implements IInternetConnectionService {}

void main() {
  late _MockGetProfile getProfile;
  late _MockInternetService internetService;
  late StreamController<void> reconnectController;

  setUpAll(() {
    registerFallbackValue(const GetCandidateProfileParams());
  });

  setUp(() {
    getProfile = _MockGetProfile();
    internetService = _MockInternetService();
    reconnectController = StreamController<void>.broadcast();
    when(
      () => internetService.connectivityRestoredStream,
    ).thenAnswer((_) => reconnectController.stream);
  });

  tearDown(() async => reconnectController.close());

  blocTest<RequestStatusBloc, RequestStatusState>(
    'maps approved profile status and id',
    build: () {
      when(() => getProfile(any())).thenAnswer(
        (_) async => const Right(
          CandidateProfileDetailEntity(id: 9, status: 'approved'),
        ),
      );
      return RequestStatusBloc(
        getCandidateProfileUseCase: getProfile,
        internetConnectionService: internetService,
      );
    },
    act: (bloc) => bloc.add(const RequestStatusEvent.fetchRequested()),
    expect: () => [
      const RequestStatusState(status: RequestStatusLoadStatus.loading),
      const RequestStatusState(
        status: RequestStatusLoadStatus.success,
        approvalStatus: RequestApprovalStatus.approved,
        requestId: 9,
      ),
    ],
  );

  blocTest<RequestStatusBloc, RequestStatusState>(
    'ignores cancelled failure without emitting error state',
    build: () {
      when(() => getProfile(any())).thenAnswer(
        (_) async => const Left(JobSeekerFailure.cancelled()),
      );
      return RequestStatusBloc(
        getCandidateProfileUseCase: getProfile,
        internetConnectionService: internetService,
      );
    },
    act: (bloc) => bloc.add(const RequestStatusEvent.fetchRequested()),
    expect: () => [
      const RequestStatusState(status: RequestStatusLoadStatus.loading),
    ],
  );

  test('close cancels connectivity subscription', () async {
    var calls = 0;
    when(() => getProfile(any())).thenAnswer((_) async {
      calls++;
      return const Right(CandidateProfileDetailEntity(id: 1, status: 'pending'));
    });

    final bloc = RequestStatusBloc(
      getCandidateProfileUseCase: getProfile,
      internetConnectionService: internetService,
    );
    await bloc.fetch();
    expect(calls, 1);

    await bloc.close();
    reconnectController.add(null);
    await Future<void>.delayed(Duration.zero);
    expect(calls, 1);
  });
}
