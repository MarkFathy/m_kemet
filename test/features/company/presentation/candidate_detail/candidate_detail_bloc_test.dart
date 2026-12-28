import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:m_kemet/core/network/request_cancellation.dart';
import 'package:m_kemet/features/company/domain/entities/candidate_detail/contact_request_result_entity.dart';
import 'package:m_kemet/features/company/domain/entities/requests/company_contact_request_entity.dart';
import 'package:m_kemet/features/company/domain/entities/shared/company_failure.dart';
import 'package:m_kemet/features/company/domain/repositories/candidate_repository.dart';
import 'package:m_kemet/features/company/domain/usecases/candidate_detail/get_candidate_detail_usecase.dart';
import 'package:m_kemet/features/company/domain/usecases/candidate_detail/send_contact_request_usecase.dart';
import 'package:m_kemet/features/company/domain/usecases/requests/get_company_contact_requests_usecase.dart';
import 'package:m_kemet/features/company/presentation/candidate_detail/bloc/candidate_detail_bloc.dart';
import 'package:m_kemet/features/company/presentation/candidate_detail/bloc/candidate_detail_event.dart';
import 'package:m_kemet/features/company/presentation/candidate_detail/bloc/candidate_detail_state.dart';
import 'package:m_kemet/shared/domain/entities/candidate_entity.dart';

class _FakeCandidateRepository implements CandidateRepository {
  final CandidateEntity detailedCandidate;
  final bool failRequests;
  final List<CompanyContactRequestEntity> requests;
  final CompanyFailure? detailFailure;

  _FakeCandidateRepository({
    required this.detailedCandidate,
    required this.failRequests,
    this.requests = const [],
    this.detailFailure,
  });

  @override
  Future<Either<CompanyFailure, CandidateEntity>> getCandidateDetail(
    String candidateId, {
    RequestCancellation? cancellation,
  }) async => detailFailure != null
      ? Left(detailFailure!)
      : Right(detailedCandidate);

  @override
  Future<Either<CompanyFailure, List<CompanyContactRequestEntity>>>
  getCompanyContactRequests({RequestCancellation? cancellation}) async {
    if (failRequests) {
      return const Left(
        CompanyFailure.server(statusCode: 500, backendMessage: 'Requests failed'),
      );
    }
    return Right(requests);
  }

  @override
  Future<Either<CompanyFailure, ContactRequestResultEntity>> sendContactRequest(
    String candidateId, {
    RequestCancellation? cancellation,
  }) async => const Right(ContactRequestResultEntity(message: 'Sent'));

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

      final bloc = CandidateDetailBloc(
        getCandidateDetailUseCase: GetCandidateDetailUseCase(repo),
        sendContactRequestUseCase: SendContactRequestUseCase(repo),
        getCompanyContactRequestsUseCase: GetCompanyContactRequestsUseCase(
          repo,
        ),
        candidateRepository: repo,
        initialCandidate: candidate,
      );

      final done = bloc.stream.firstWhere(
        (s) => s.status != CandidateDetailStatus.loading,
      );
      bloc.add(const CandidateDetailEvent.fetchRequested());
      await done;

      expect(bloc.state.status, CandidateDetailStatus.success);
      expect(bloc.state.candidate.id, '42');
      await bloc.close();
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
      const reqFor42 = CompanyContactRequestEntity(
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
        candidateRepository: repo,
        initialCandidate: candidate5,
      );

      final done = bloc.stream.firstWhere(
        (s) => s.status != CandidateDetailStatus.loading,
      );
      bloc.add(const CandidateDetailEvent.fetchRequested());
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
      const reqFor10 = CompanyContactRequestEntity(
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
        candidateRepository: repo,
        initialCandidate: candidate99,
      );

      final done = bloc.stream.firstWhere(
        (s) => s.status != CandidateDetailStatus.loading,
      );
      bloc.add(const CandidateDetailEvent.fetchRequested());
      await done;

      expect(bloc.state.isContactRequestSent, isFalse);
      await bloc.close();
    },
  );

  test('ignores CancelledCompanyFailure without emitting failure state', () async {
    const candidate = CandidateEntity(
      id: '42',
      name: 'Ahmed',
      profession: 'Engineer',
    );
    final repo = _FakeCandidateRepository(
      detailedCandidate: candidate,
      failRequests: false,
      detailFailure: const CompanyFailure.cancelled(),
    );

    final bloc = CandidateDetailBloc(
      getCandidateDetailUseCase: GetCandidateDetailUseCase(repo),
      sendContactRequestUseCase: SendContactRequestUseCase(repo),
      getCompanyContactRequestsUseCase: GetCompanyContactRequestsUseCase(repo),
      candidateRepository: repo,
      initialCandidate: candidate,
    );

    final emitted = <CandidateDetailState>[];
    final sub = bloc.stream.listen(emitted.add);
    bloc.add(const CandidateDetailEvent.fetchRequested());
    await Future<void>.delayed(const Duration(milliseconds: 20));
    await sub.cancel();

    expect(
      emitted.any((s) => s.status == CandidateDetailStatus.failure),
      isFalse,
    );
    await bloc.close();
  });

  test(
    'leaves contactRequestStatusLabel null when backend provides no label',
    () async {
      const candidate = CandidateEntity(
        id: '42',
        name: 'Ahmed',
        profession: 'Engineer',
      );
      final repo = _FakeCandidateRepository(
        detailedCandidate: candidate,
        failRequests: false,
      );

      final bloc = CandidateDetailBloc(
        getCandidateDetailUseCase: GetCandidateDetailUseCase(repo),
        sendContactRequestUseCase: SendContactRequestUseCase(repo),
        getCompanyContactRequestsUseCase: GetCompanyContactRequestsUseCase(
          repo,
        ),
        candidateRepository: repo,
        initialCandidate: candidate,
      );

      final done = bloc.stream.firstWhere((s) => s.isContactRequestSent);
      bloc.add(const CandidateDetailEvent.contactRequestSent());
      await done;

      expect(bloc.state.contactRequestStatusLabel, isNull);
      await bloc.close();
    },
  );
}
