import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:m_kemet/features/job_seeker/data/models/companies/company_listing_model.dart';
import 'package:m_kemet/features/job_seeker/domain/entities/companies/paginated_companies_entity.dart';

part 'paginated_companies_model.freezed.dart';

@Freezed(fromJson: false, toJson: false)
abstract class PaginatedCompaniesModel with _$PaginatedCompaniesModel {
  const PaginatedCompaniesModel._();

  const factory PaginatedCompaniesModel({
    required List<CompanyListingModel> companies,
    required int currentPage,
    required bool hasMore,
    int? lastPage,
    int? total,
  }) = _PaginatedCompaniesModel;

  factory PaginatedCompaniesModel.fromApiResponse(
    Object? data, {
    required int requestedPage,
    required int requestedPerPage,
  }) {
    var companies = <CompanyListingModel>[];
    var currentPage = requestedPage;
    int? lastPage;
    int? total;
    bool? hasNextPage;

    if (data is Map<String, dynamic>) {
      final dataField = data['data'];
      final nestedData = dataField is Map<String, dynamic> ? dataField : null;

      if (dataField is List) {
        companies = dataField
            .whereType<Map<String, dynamic>>()
            .map(CompanyListingModel.fromJson)
            .toList();
      } else if (nestedData != null && nestedData['data'] is List) {
        companies = (nestedData['data'] as List)
            .whereType<Map<String, dynamic>>()
            .map(CompanyListingModel.fromJson)
            .toList();
      }

      final pagination = data['pagination'] is Map<String, dynamic>
          ? data['pagination'] as Map<String, dynamic>
          : (data['meta'] is Map<String, dynamic>
                ? data['meta'] as Map<String, dynamic>
                : nestedData ?? data);

      currentPage =
          int.tryParse(pagination['current_page']?.toString() ?? '') ??
          requestedPage;
      lastPage = int.tryParse(pagination['last_page']?.toString() ?? '');
      total = int.tryParse(pagination['total']?.toString() ?? '');

      final links = data['links'];
      if (links is Map<String, dynamic>) {
        hasNextPage = links['next'] != null;
      } else if (pagination['next_page_url'] != null) {
        hasNextPage = true;
      }
    } else if (data is List) {
      companies = data
          .whereType<Map<String, dynamic>>()
          .map(CompanyListingModel.fromJson)
          .toList();
    }

    final bool hasMore;
    if (hasNextPage != null) {
      hasMore = hasNextPage;
    } else if (lastPage != null) {
      hasMore = currentPage < lastPage;
    } else {
      hasMore = companies.isNotEmpty && companies.length >= requestedPerPage;
    }

    return PaginatedCompaniesModel(
      companies: companies,
      currentPage: currentPage,
      lastPage: lastPage,
      total: total,
      hasMore: hasMore,
    );
  }

  PaginatedCompaniesEntity toEntity() => PaginatedCompaniesEntity(
    companies: companies.map((c) => c.toEntity()).toList(),
    currentPage: currentPage,
    hasMore: hasMore,
    lastPage: lastPage,
    total: total,
  );
}
