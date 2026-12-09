import 'package:dartz/dartz.dart';
import 'package:m_kemet/src/core/error/failure.dart';
import 'package:m_kemet/src/core/network/api_call_helper.dart';
import 'package:m_kemet/src/features/company/data/datasources/candidate_local_data_source.dart';
import 'package:m_kemet/src/features/company/data/datasources/candidate_remote_data_source.dart';
import 'package:m_kemet/src/features/company/data/models/company_contact_request_model.dart';
import 'package:m_kemet/src/features/company/domain/entities/candidate_entity.dart';
import 'package:m_kemet/src/features/company/domain/entities/candidate_filter_entity.dart';
import 'package:m_kemet/src/features/company/domain/repositories/candidate_repository.dart';

class CandidateRepositoryImpl implements CandidateRepository {
  final CandidateRemoteDataSource remoteDataSource;
  final CandidateLocalDataSource localDataSource;

  CandidateRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
  });

  @override
  Future<Either<Failure, List<CandidateEntity>>> getCandidates() => safeApiCall(
    remoteDataSource.getCandidates,
    fallbackMessage: 'Failed to load job seekers',
  );

  @override
  Future<Either<Failure, List<CandidateEntity>>> filterCandidates(
    CandidateFilterEntity filter,
  ) => safeApiCall(
    () => remoteDataSource.filterCandidates(filter),
    fallbackMessage: 'Failed to filter job seekers',
  );

  @override
  Future<Either<Failure, List<CandidateEntity>>> getSavedCandidates() =>
      safeApiCall(
        remoteDataSource.getSavedCandidates,
        fallbackMessage: 'Failed to load saved candidates',
      );

  @override
  Future<Either<Failure, CandidateEntity>> toggleSaveCandidate(
    String candidateId,
  ) => safeApiCall(
    () => remoteDataSource.toggleSaveCandidate(candidateId),
    fallbackMessage: 'Failed to update bookmark',
  );

  @override
  Future<Either<Failure, CandidateEntity>> getCandidateDetail(
    String candidateId,
  ) => safeApiCall(
    () => remoteDataSource.getCandidateDetail(candidateId),
    fallbackMessage: 'Failed to load candidate details',
  );

  @override
  Future<Either<Failure, Map<String, dynamic>>> sendContactRequest(
    String candidateId,
  ) => safeApiCall(
    () => remoteDataSource.sendContactRequest(candidateId),
    fallbackMessage: 'Failed to send contact request',
  );

  @override
  Future<Either<Failure, List<CompanyContactRequestModel>>>
  getCompanyContactRequests() => safeApiCall(
    remoteDataSource.getCompanyContactRequests,
    fallbackMessage: 'Failed to fetch contact requests',
  );
}
