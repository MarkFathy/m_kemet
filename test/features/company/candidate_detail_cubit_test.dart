import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:m_kemet/src/core/error/exceptions.dart';
import 'package:m_kemet/src/core/error/failure.dart';
import 'package:m_kemet/src/features/company/data/datasources/candidate_local_data_source.dart';
import 'package:m_kemet/src/features/company/data/models/company_contact_request_model.dart';
import 'package:m_kemet/src/features/company/domain/entities/candidate_entity.dart';
import 'package:m_kemet/src/features/company/domain/entities/candidate_filter_entity.dart';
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

  @override
  Future<List<CandidateEntity>> getCandidates() async => const [];

  @override
  Future<List<CandidateEntity>> filterCandidates(
    CandidateFilterEntity filter,
  ) async => const [];

  @override
  Future<List<CandidateEntity>> getSavedCandidates() async => const [];

  @override
  Future<CandidateEntity> toggleSaveCandidate(String candidateId) =>
      throw UnimplementedError();
}

class _FakeCandidateRepository implements CandidateRepository {
  final CandidateEntity detailedCandidate;
  final bool failRequests;

  _FakeCandidateRepository({
    required this.detailedCandidate,
    required this.failRequests,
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
    return const Right([]);
  }

  @override
  Future<Either<Failure, Map<String, dynamic>>> sendContactRequest(
    String candidateId,
  ) async => const Right({'message': 'Sent'});

  @override
  Future<Either<Failure, List<CandidateEntity>>> getCandidates() async =>
      const Right([]);

  @override
  Future<Either<Failure, List<CandidateEntity>>> filterCandidates(
    CandidateFilterEntity filter,
  ) async => const Right([]);

  @override
  Future<Either<Failure, List<CandidateEntity>>> getSavedCandidates() async =>
      const Right([]);

  @override
  Future<Either<Failure, CandidateEntity>> toggleSaveCandidate(
    String candidateId,
  ) => throw UnimplementedError();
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
}
