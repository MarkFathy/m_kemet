import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:m_kemet/features/job_seeker/domain/entities/companies/company_listing_entity.dart';

part 'paginated_companies_entity.freezed.dart';

@freezed
abstract class PaginatedCompaniesEntity with _$PaginatedCompaniesEntity {
  const factory PaginatedCompaniesEntity({
    required List<CompanyListingEntity> companies,
    required int currentPage,
    required bool hasMore,
    int? lastPage,
    int? total,
  }) = _PaginatedCompaniesEntity;
}
