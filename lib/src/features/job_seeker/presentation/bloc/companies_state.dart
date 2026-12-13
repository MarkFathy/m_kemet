import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:m_kemet/src/features/job_seeker/domain/entities/company_listing_entity.dart';

part 'companies_state.freezed.dart';

enum CompaniesStatus { initial, loading, success, failure }

@freezed
abstract class CompaniesState with _$CompaniesState {
  const factory CompaniesState({
    @Default(CompaniesStatus.initial) CompaniesStatus status,
    @Default(<CompanyListingEntity>[]) List<CompanyListingEntity> companies,
    String? errorMessage,
    @Default(1) int currentPage,
    @Default(true) bool hasMore,
    @Default(false) bool isLoadingMore,
    int? totalCompanies,
  }) = _CompaniesState;
}
