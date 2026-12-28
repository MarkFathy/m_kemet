import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:m_kemet/core/network/request_cancellation.dart';
import 'package:m_kemet/features/job_seeker/domain/entities/companies/paginated_companies_entity.dart';
import 'package:m_kemet/features/job_seeker/domain/entities/shared/job_seeker_failure.dart';
import 'package:m_kemet/features/job_seeker/domain/repositories/job_seeker_repository.dart';
import 'package:m_kemet/features/job_seeker/domain/usecases/shared/job_seeker_usecase.dart';

part 'get_companies_usecase.freezed.dart';

@freezed
abstract class GetCompaniesParams with _$GetCompaniesParams {
  const factory GetCompaniesParams({
    @Default(1) int page,
    @Default(10) int perPage,
    RequestCancellation? cancellation,
  }) = _GetCompaniesParams;
}

class GetCompaniesUseCase
    implements JobSeekerUseCase<PaginatedCompaniesEntity, GetCompaniesParams> {
  final JobSeekerRepository repository;

  const GetCompaniesUseCase(this.repository);

  @override
  Future<Either<JobSeekerFailure, PaginatedCompaniesEntity>> call(
    GetCompaniesParams params,
  ) => repository.getCompanies(
    page: params.page,
    perPage: params.perPage,
    cancellation: params.cancellation,
  );
}
