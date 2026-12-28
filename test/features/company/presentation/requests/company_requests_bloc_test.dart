import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:m_kemet/core/network/internet_connection_service.dart';
import 'package:m_kemet/core/network/request_cancellation.dart';
import 'package:m_kemet/features/company/domain/entities/requests/company_contact_request_entity.dart';
import 'package:m_kemet/features/company/domain/entities/shared/company_failure.dart';
import 'package:m_kemet/features/company/domain/usecases/requests/get_company_contact_requests_usecase.dart';
import 'package:m_kemet/features/company/presentation/requests/bloc/company_requests_bloc.dart';
import 'package:m_kemet/features/company/presentation/requests/bloc/company_requests_event.dart';
import 'package:m_kemet/features/company/presentation/requests/bloc/company_requests_state.dart';
import 'package:mocktail/mocktail.dart';

class _MockGetRequests extends Mock
    implements GetCompanyContactRequestsUseCase {}

class _MockInternetConnectionService extends Mock
    implements IInternetConnectionService {}

void main() {
  late _MockGetRequests useCase;
  late _MockInternetConnectionService internetService;
  late StreamController<void> restoreController;

  const sample = CompanyContactRequestEntity(
    id: 1,
    name: 'Ahmed',
    profession: 'Welder',
    status: 'pending',
    statusLabel: 'Pending',
  );

  setUp(() {
    useCase = _MockGetRequests();
    internetService = _MockInternetConnectionService();
    restoreController = StreamController<void>.broadcast();
    when(
      () => internetService.connectivityRestoredStream,
    ).thenAnswer((_) => restoreController.stream);
  });

  tearDown(() async => restoreController.close());

  group('CompanyRequestsBloc', () {
    blocTest<CompanyRequestsBloc, CompanyRequestsState>(
      'emits [loading, success] when fetch succeeds',
      build: () {
        when(
          () => useCase(cancellation: any(named: 'cancellation')),
        ).thenAnswer((_) async => const Right([sample]));
        return CompanyRequestsBloc(getRequestsUseCase: useCase);
      },
      act: (bloc) => bloc.fetch(),
      expect: () => [
        const CompanyRequestsState(status: CompanyRequestsStatus.loading),
        const CompanyRequestsState(
          status: CompanyRequestsStatus.success,
          requests: [sample],
        ),
      ],
    );

    blocTest<CompanyRequestsBloc, CompanyRequestsState>(
      'emits [loading, failure] with typed CompanyFailure when fetch fails',
      build: () {
        when(
          () => useCase(cancellation: any(named: 'cancellation')),
        ).thenAnswer(
          (_) async => const Left(
            CompanyFailure.server(statusCode: 500, backendMessage: 'Server error'),
          ),
        );
        return CompanyRequestsBloc(getRequestsUseCase: useCase);
      },
      act: (bloc) => bloc.fetch(),
      expect: () => [
        const CompanyRequestsState(status: CompanyRequestsStatus.loading),
        const CompanyRequestsState(
          status: CompanyRequestsStatus.failure,
          failure: CompanyFailure.server(
            statusCode: 500,
            backendMessage: 'Server error',
          ),
        ),
      ],
    );

    blocTest<CompanyRequestsBloc, CompanyRequestsState>(
      'resets state on CompanyRequestsSessionReset',
      build: () {
        when(
          () => useCase(cancellation: any(named: 'cancellation')),
        ).thenAnswer((_) async => const Right([sample]));
        return CompanyRequestsBloc(getRequestsUseCase: useCase);
      },
      act: (bloc) async {
        await bloc.fetch();
        bloc.add(const CompanyRequestsEvent.sessionReset());
      },
      expect: () => [
        const CompanyRequestsState(status: CompanyRequestsStatus.loading),
        const CompanyRequestsState(
          status: CompanyRequestsStatus.success,
          requests: [sample],
        ),
        const CompanyRequestsState(),
      ],
    );

    test('connectivity restore does NOT fetch before session is active', () async {
      final bloc = CompanyRequestsBloc(
        getRequestsUseCase: useCase,
        internetConnectionService: internetService,
      );

      restoreController.add(null);
      await Future<void>.delayed(const Duration(milliseconds: 20));

      verifyNever(() => useCase(cancellation: any(named: 'cancellation')));
      await bloc.close();
    });

    test('connectivity restore refreshes when session is active and stops after sessionReset', () async {
      when(
        () => useCase(cancellation: any(named: 'cancellation')),
      ).thenAnswer((_) async => const Right([sample]));

      final bloc = CompanyRequestsBloc(
        getRequestsUseCase: useCase,
        internetConnectionService: internetService,
      );

      await bloc.fetch();
      clearInteractions(useCase);

      restoreController.add(null);
      await Future<void>.delayed(const Duration(milliseconds: 20));
      verify(() => useCase(cancellation: any(named: 'cancellation')))
          .called(1);

      clearInteractions(useCase);
      bloc.add(const CompanyRequestsEvent.sessionReset());
      await Future<void>.delayed(const Duration(milliseconds: 20));

      restoreController.add(null);
      await Future<void>.delayed(const Duration(milliseconds: 20));
      verifyNever(() => useCase(cancellation: any(named: 'cancellation')));

      await bloc.close();
    });

    test('sessionReset cancels in-flight RequestCancellation', () async {
      RequestCancellation? captured;
      final completer =
          Completer<Either<CompanyFailure, List<CompanyContactRequestEntity>>>();
      when(
        () => useCase(cancellation: any(named: 'cancellation')),
      ).thenAnswer((inv) {
        captured = inv.namedArguments[#cancellation] as RequestCancellation?;
        return completer.future;
      });

      final bloc = CompanyRequestsBloc(getRequestsUseCase: useCase)
        ..add(const CompanyRequestsEvent.fetchRequested());
      await Future<void>.delayed(const Duration(milliseconds: 10));

      expect(captured?.isCancelled, isFalse);
      bloc.add(const CompanyRequestsEvent.sessionReset());
      await Future<void>.delayed(const Duration(milliseconds: 10));

      expect(captured?.isCancelled, isTrue);
      completer.complete(const Right([sample]));
      await Future<void>.delayed(const Duration(milliseconds: 10));
      expect(bloc.state, const CompanyRequestsState());

      await bloc.close();
    });

    test('ignores CancelledCompanyFailure without emitting failure', () async {
      when(
        () => useCase(cancellation: any(named: 'cancellation')),
      ).thenAnswer((_) async => const Left(CompanyFailure.cancelled()));

      final bloc = CompanyRequestsBloc(getRequestsUseCase: useCase);
      final emitted = <CompanyRequestsState>[];
      final sub = bloc.stream.listen(emitted.add);

      await bloc.fetch();
      await sub.cancel();

      expect(
        emitted.any((s) => s.status == CompanyRequestsStatus.failure),
        isFalse,
      );
      await bloc.close();
    });
  });
}
