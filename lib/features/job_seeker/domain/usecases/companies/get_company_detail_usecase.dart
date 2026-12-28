import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:m_kemet/core/network/request_cancellation.dart';
import 'package:m_kemet/features/job_seeker/domain/entities/companies/company_listing_entity.dart';
import 'package:m_kemet/features/job_seeker/domain/entities/shared/job_seeker_failure.dart';
import 'package:m_kemet/features/job_seeker/domain/repositories/job_seeker_repository.dart';
import 'package:m_kemet/features/job_seeker/domain/usecases/shared/job_seeker_usecase.dart';

part 'get_company_detail_usecase.freezed.dart';

@freezed
abstract class GetCompanyDetailParams with _$GetCompanyDetailParams {
  const factory GetCompanyDetailParams({
    required int companyId,
    RequestCancellation? cancellation,
  }) = _GetCompanyDetailParams;
}

class GetCompanyDetailUseCase
    implements JobSeekerUseCase<CompanyListingEntity, GetCompanyDetailParams> {
  final JobSeekerRepository repository;

  const GetCompanyDetailUseCase(this.repository);

  @override
  Future<Either<JobSeekerFailure, CompanyListingEntity>> call(
    GetCompanyDetailParams params,
  ) => repository.getCompanyDetail(
    params.companyId,
    cancellation: params.cancellation,
  );
}
