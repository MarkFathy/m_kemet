import 'package:dio/dio.dart';
import 'package:fpdart/fpdart.dart';
import 'package:m_kemet/src/core/error/failure.dart';
import 'package:m_kemet/src/core/usecases/usecase.dart';
import 'package:m_kemet/src/features/job_seeker/domain/entities/company_listing_entity.dart';
import 'package:m_kemet/src/features/job_seeker/domain/repositories/job_seeker_repository.dart';

class GetCompanyDetailUseCase
    implements BaseUseCase<CompanyListingEntity, int> {
  final JobSeekerRepository repository;

  GetCompanyDetailUseCase(this.repository);

  @override
  Future<Either<Failure, CompanyListingEntity>> call(
    int companyId, {
    CancelToken? cancelToken,
  }) => repository.getCompanyDetail(companyId, cancelToken: cancelToken);
}
