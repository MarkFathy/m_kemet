import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:m_kemet/src/core/error/exceptions.dart';
import 'package:m_kemet/src/core/error/failure.dart';
import 'package:m_kemet/src/features/company/data/datasources/candidate_local_data_source.dart';
import 'package:m_kemet/src/features/company/data/models/company_contact_request_model.dart';
import 'package:m_kemet/src/features/company/domain/entities/candidate_entity.dart';
import 'package:m_kemet/src/features/company/domain/repositories/candidate_repository.dart';
import 'package:m_kemet/src/features/company/domain/usecases/get_candidate_detail_usecase.dart';
import 'package:m_kemet/src/features/company/domain/usecases/get_company_contact_requests_usecase.dart';
import 'package:m_kemet/src/features/company/domain/usecases/send_contact_request_usecase.dart';
import 'package:m_kemet/src/features/company/presentation/bloc/candidate_detail_bloc.dart';
import 'package:m_kemet/src/features/company/presentation/bloc/candidate_detail_state.dart';

class _FakeCandidateLocalDataSource implements CandidateLocalDataSource {
  @override
  bool isCandidateContactRequested(String identifier) => false;

  @override
  String? getCachedContactStatus(String identifier) => null;

  @override
  Future<void> cacheCandidateContactRequest(
    String identifier,
    String statusLabel,
  ) async {}

  @override
  Future<void> clearCandidateContactRequestCache(String identifier) async {}

  @override
  Future<void> clearAllContactRequestCaches() async {}
}

class _FakeCandidateRepository implements CandidateRepository {
  final CandidateEntity detailedCandidate;
  final bool failRequests;
  final List<CompanyContactRequestModel> requests;

  _FakeCandidateRepository({
    required this.detailedCandidate,
    required this.failRequests,
    this.requests = const [],
  });

  @override
  Future<Either<Failure, CandidateEntity>> getCandidateDetail(
    String candidateId,
  ) async => Right(detailedCandidate);

  @override
  Future<Either<Failure, List<CompanyContactRequestModel>>>
  getCompanyContactRequests() async {
    if (failRequests) {
      return const Left(
        ServerFailure(ServerException(500, 'Requests failed', null)),
      );
    }
    return Right(requests);
  }

  @override
  Future<Either<Failure, Map<String, dynamic>>> sendContactRequest(
    String candidateId,
  ) async => const Right({'message': 'Sent'});
}

void main() {
  test(
    'CandidateDetailBloc emits success even if contact-requests check fails',
    () async {
      const candidate = CandidateEntity(
        id: '42',
        name: 'Ahmed',
        profession: 'Engineer',
      );
      final repo = _FakeCandidateRepository(
        detailedCandidate: candidate,
        failRequests: true,
      );

      final cubit = CandidateDetailBloc(
        getCandidateDetailUseCase: GetCandidateDetailUseCase(repo),
        sendContactRequestUseCase: SendContactRequestUseCase(repo),
        getCompanyContactRequestsUseCase: GetCompanyContactRequestsUseCase(
          repo,
        ),
        localDataSource: _FakeCandidateLocalDataSource(),
        initialCandidate: candidate,
      );

      final done = cubit.stream.firstWhere(
        (s) => s.status != CandidateDetailStatus.loading,
      );
      cubit.fetchCandidateDetail();
      await done;

      expect(cubit.state.status, CandidateDetailStatus.success);
      expect(cubit.state.candidate.id, '42');
      await cubit.close();
    },
  );

  test(
    'does NOT mark candidate #5 as contact-requested when request #5 belongs to candidate #42',
    () async {
      const candidate5 = CandidateEntity(
        id: '5',
        name: 'Candidate Five',
        profession: 'Driver',
      );
      const reqFor42 = CompanyContactRequestModel(
        id: 5,
        name: 'Other Person',
        profession: 'Engineer',
        status: 'pending',
        statusLabel: 'Pending',
        createdAt: '',
        candidate: CandidateEntity(
          id: '42',
          name: 'Other Person',
          profession: 'Engineer',
        ),
      );
      final repo = _FakeCandidateRepository(
        detailedCandidate: candidate5,
        failRequests: false,
        requests: [reqFor42],
      );

      final bloc = CandidateDetailBloc(
        getCandidateDetailUseCase: GetCandidateDetailUseCase(repo),
        sendContactRequestUseCase: SendContactRequestUseCase(repo),
        getCompanyContactRequestsUseCase: GetCompanyContactRequestsUseCase(
          repo,
        ),
        localDataSource: _FakeCandidateLocalDataSource(),
        initialCandidate: candidate5,
      );

      final done = bloc.stream.firstWhere(
        (s) => s.status != CandidateDetailStatus.loading,
      );
      bloc.fetchCandidateDetail();
      await done;

      expect(bloc.state.isContactRequestSent, isFalse);
      await bloc.close();
    },
  );

  test(
    'does NOT mark candidate #99 as contact-requested when candidate #10 shares the same Arabic name',
    () async {
      const candidate99 = CandidateEntity(
        id: '99',
        name: 'أحمد محمد',
        profession: 'Driver',
      );
      const reqFor10 = CompanyContactRequestModel(
        id: 1,
        name: 'أحمد محمد',
        profession: 'Engineer',
        status: 'pending',
        statusLabel: 'Pending',
        createdAt: '',
        candidate: CandidateEntity(
          id: '10',
          name: 'أحمد محمد',
          profession: 'Engineer',
        ),
      );
      final repo = _FakeCandidateRepository(
        detailedCandidate: candidate99,
        failRequests: false,
        requests: [reqFor10],
      );

      final bloc = CandidateDetailBloc(
        getCandidateDetailUseCase: GetCandidateDetailUseCase(repo),
        sendContactRequestUseCase: SendContactRequestUseCase(repo),
        getCompanyContactRequestsUseCase: GetCompanyContactRequestsUseCase(
          repo,
        ),
        localDataSource: _FakeCandidateLocalDataSource(),
        initialCandidate: candidate99,
      );

      final done = bloc.stream.firstWhere(
        (s) => s.status != CandidateDetailStatus.loading,
      );
      bloc.fetchCandidateDetail();
      await done;

      expect(bloc.state.isContactRequestSent, isFalse);
      await bloc.close();
    },
  );
}
