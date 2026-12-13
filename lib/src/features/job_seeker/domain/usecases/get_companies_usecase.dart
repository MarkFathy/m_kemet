import 'package:dio/dio.dart';
import 'package:fpdart/fpdart.dart';
import 'package:m_kemet/src/core/error/failure.dart';
import 'package:m_kemet/src/core/usecases/usecase.dart';
import 'package:m_kemet/src/features/job_seeker/domain/entities/paginated_companies_entity.dart';
import 'package:m_kemet/src/features/job_seeker/domain/repositories/job_seeker_repository.dart';

class GetCompaniesParams {
  final int page;
  final int perPage;

  const GetCompaniesParams({this.page = 1, this.perPage = 10});
}

class GetCompaniesUseCase
    implements BaseUseCase<PaginatedCompaniesEntity, GetCompaniesParams> {
  final JobSeekerRepository repository;

  GetCompaniesUseCase(this.repository);

  @override
  Future<Either<Failure, PaginatedCompaniesEntity>> call(
    GetCompaniesParams params, {
    CancelToken? cancelToken,
  }) => repository.getCompanies(
    page: params.page,
    perPage: params.perPage,
    cancelToken: cancelToken,
  );
}
