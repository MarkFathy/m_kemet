import 'package:dio/dio.dart';
import 'package:fpdart/fpdart.dart';
import 'package:m_kemet/core/error/exceptions.dart';
import 'package:m_kemet/core/network/request_cancellation.dart';
import 'package:m_kemet/features/company/data/datasources/candidate_local_data_source.dart';
import 'package:m_kemet/features/company/data/datasources/candidate_remote_data_source.dart';
import 'package:m_kemet/features/company/domain/entities/candidate_detail/contact_request_result_entity.dart';
import 'package:m_kemet/features/company/domain/entities/requests/company_contact_request_entity.dart';
import 'package:m_kemet/features/company/domain/entities/shared/company_failure.dart';
import 'package:m_kemet/features/company/domain/repositories/candidate_repository.dart';
import 'package:m_kemet/shared/domain/entities/candidate_entity.dart';

final class CandidateRepositoryImpl implements CandidateRepository {
  final CandidateRemoteDataSource remoteDataSource;
  final CandidateLocalDataSource localDataSource;

  CandidateRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
  });

  @override
  Future<Either<CompanyFailure, CandidateEntity>> getCandidateDetail(
    String candidateId, {
    RequestCancellation? cancellation,
  }) => _guard(
    cancellation: cancellation,
    run: (cancelToken) => remoteDataSource.getCandidateDetail(
      candidateId,
      cancelToken: cancelToken,
    ),
  );

  @override
  Future<Either<CompanyFailure, ContactRequestResultEntity>> sendContactRequest(
    String candidateId, {
    RequestCancellation? cancellation,
  }) => _guard(
    cancellation: cancellation,
    run: (cancelToken) async {
      final model = await remoteDataSource.sendContactRequest(
        candidateId,
        cancelToken: cancelToken,
      );
      return model.toEntity();
    },
  );

  @override
  Future<Either<CompanyFailure, List<CompanyContactRequestEntity>>>
  getCompanyContactRequests({RequestCancellation? cancellation}) => _guard(
    cancellation: cancellation,
    run: (cancelToken) async {
      final models = await remoteDataSource.getCompanyContactRequests(
        cancelToken: cancelToken,
      );
      return models.map((m) => m.toEntity()).toList();
    },
  );

  @override
  bool isCandidateContactRequested(String identifier) =>
      localDataSource.isCandidateContactRequested(identifier);

  @override
  String? getCachedContactStatus(String identifier) =>
      localDataSource.getCachedContactStatus(identifier);

  @override
  Future<void> cacheCandidateContactRequest(
    String identifier,
    String statusLabel,
  ) => localDataSource.cacheCandidateContactRequest(identifier, statusLabel);

  @override
  Future<void> clearCandidateContactRequestCache(String identifier) =>
      localDataSource.clearCandidateContactRequestCache(identifier);

  Future<Either<CompanyFailure, T>> _guard<T>({
    required Future<T> Function(CancelToken? cancelToken) run,
    RequestCancellation? cancellation,
  }) async {
    CancelToken? cancelToken;
    void Function()? listener;
    if (cancellation != null) {
      if (cancellation.isCancelled) {
        return const Left(CompanyFailure.cancelled());
      }
      cancelToken = CancelToken();
      listener = () {
        if (!cancelToken!.isCancelled) {
          cancelToken.cancel();
        }
      };
      cancellation.addListener(listener);
    }

    try {
      final result = await run(cancelToken);
      return Right(result);
    } on DioException catch (e) {
      return Left(_mapDioException(e));
    } on ServerException catch (e) {
      return Left(_mapServerException(e));
    } on FormatException {
      return const Left(CompanyFailure.invalidResponse());
    } on Object {
      return const Left(CompanyFailure.server());
    } finally {
      if (cancellation != null && listener != null) {
        cancellation.removeListener(listener);
      }
    }
  }

  CompanyFailure _mapDioException(DioException e) {
    final error = e.error;
    if (error is ServerException) {
      return _mapServerException(error);
    }
    return switch (e.type) {
      DioExceptionType.cancel => const CompanyFailure.cancelled(),
      DioExceptionType.connectionTimeout ||
      DioExceptionType.receiveTimeout ||
      DioExceptionType.sendTimeout ||
      DioExceptionType.connectionError => const CompanyFailure.network(),
      DioExceptionType.badResponse => switch (e.response?.statusCode) {
        404 => const CompanyFailure.notFound(),
        409 => const CompanyFailure.conflict(),
        _ => CompanyFailure.server(statusCode: e.response?.statusCode),
      },
      _ => const CompanyFailure.server(),
    };
  }

  CompanyFailure _mapServerException(ServerException e) {
    if (e is CancelledException) return const CompanyFailure.cancelled();
    if (e is NetworkException) return const CompanyFailure.network();
    if (e is NotFoundException || e.statusCode == 404) {
      return const CompanyFailure.notFound();
    }
    if (e is ConflictException || e.statusCode == 409) {
      final msg = e.message.trim();
      return CompanyFailure.conflict(backendMessage: msg.isEmpty ? null : msg);
    }
    final msg = e.message.trim();
    return CompanyFailure.server(
      statusCode: e.statusCode,
      backendMessage: msg.isEmpty ? null : msg,
    );
  }
}
