import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:m_kemet/core/error/exceptions.dart';
import 'package:m_kemet/core/error/failure.dart';
import 'package:m_kemet/features/company/data/models/company_contact_request_model.dart';
import 'package:m_kemet/features/company/domain/usecases/get_company_contact_requests_usecase.dart';
import 'package:m_kemet/features/company/presentation/bloc/company_requests_bloc.dart';
import 'package:m_kemet/features/company/presentation/bloc/company_requests_event.dart';
import 'package:m_kemet/features/company/presentation/bloc/company_requests_state.dart';
import 'package:mocktail/mocktail.dart';

class _MockGetRequests extends Mock
    implements GetCompanyContactRequestsUseCase {}

void main() {
  late _MockGetRequests useCase;

  setUp(() {
    useCase = _MockGetRequests();
  });

  const sample = CompanyContactRequestModel(
    id: 1,
    name: 'Ahmed',
    profession: 'Welder',
    status: 'pending',
    statusLabel: 'Pending',
  );

  group('CompanyRequestsBloc', () {
    blocTest<CompanyRequestsBloc, CompanyRequestsState>(
      'emits [loading, success] when fetch succeeds',
      build: () {
        when(() => useCase()).thenAnswer((_) async => const Right([sample]));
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
      'emits [loading, failure] when fetch fails',
      build: () {
        when(() => useCase()).thenAnswer(
          (_) async => const Left(
            ServerFailure(ServerException(500, 'Server error', null)),
          ),
        );
        return CompanyRequestsBloc(getRequestsUseCase: useCase);
      },
      act: (bloc) => bloc.fetch(),
      expect: () => [
        const CompanyRequestsState(status: CompanyRequestsStatus.loading),
        const CompanyRequestsState(
          status: CompanyRequestsStatus.failure,
          errorMessage: 'Server error',
        ),
      ],
    );

    blocTest<CompanyRequestsBloc, CompanyRequestsState>(
      'resets state on CompanyRequestsSessionReset',
      build: () {
        when(() => useCase()).thenAnswer((_) async => const Right([sample]));
        return CompanyRequestsBloc(getRequestsUseCase: useCase);
      },
      act: (bloc) async {
        await bloc.fetch();
        bloc.add(const CompanyRequestsSessionReset());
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
  });
}
