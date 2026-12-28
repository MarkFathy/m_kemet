import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:m_kemet/features/job_seeker/domain/entities/companies/company_listing_entity.dart';
import 'package:m_kemet/features/job_seeker/domain/entities/shared/job_seeker_failure.dart';

part 'companies_state.freezed.dart';

enum CompaniesStatus { initial, loading, success, failure }

@freezed
abstract class CompaniesState with _$CompaniesState {
  const factory CompaniesState({
    @Default(CompaniesStatus.initial) CompaniesStatus status,
    @Default(<CompanyListingEntity>[]) List<CompanyListingEntity> companies,
    JobSeekerFailure? failure,
    JobSeekerFailure? loadMoreFailure,
    @Default(1) int currentPage,
    @Default(true) bool hasMore,
    @Default(false) bool isLoadingMore,
    int? totalCompanies,
  }) = _CompaniesState;
}
