import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:m_kemet/features/candidate_search/domain/entities/search/paginated_candidates_entity.dart';
import 'package:m_kemet/shared/data/models/candidate_model.dart';
import 'package:m_kemet/shared/domain/entities/candidate_entity.dart';

part 'paginated_candidates_model.freezed.dart';

@Freezed(fromJson: false, toJson: false)
abstract class PaginatedCandidatesModel with _$PaginatedCandidatesModel {
  const PaginatedCandidatesModel._();

  const factory PaginatedCandidatesModel({
    required List<CandidateEntity> candidates,
    required int currentPage,
    required bool hasMore,
    int? lastPage,
    int? total,
  }) = _PaginatedCandidatesModel;

  factory PaginatedCandidatesModel.fromApiResponse(
    Object? data, {
    required int requestedPage,
    required int requestedPerPage,
  }) {
    var candidates = <CandidateEntity>[];
    var currentPage = requestedPage;
    int? lastPage;
    int? total;
    bool? hasNextPage;

    if (data is Map<String, dynamic>) {
      final dataField = data['data'];
      final nestedData = dataField is Map<String, dynamic> ? dataField : null;

      // 1. Extract candidates list
      if (dataField is List) {
        candidates = dataField
            .whereType<Map<String, dynamic>>()
            .map(CandidateModel.fromJson)
            .toList();
      } else if (nestedData != null && nestedData['data'] is List) {
        candidates = (nestedData['data'] as List)
            .whereType<Map<String, dynamic>>()
            .map(CandidateModel.fromJson)
            .toList();
      } else if (data['candidates'] is List) {
        candidates = (data['candidates'] as List)
            .whereType<Map<String, dynamic>>()
            .map(CandidateModel.fromJson)
            .toList();
      }

      // 2. Extract pagination metadata
      final meta = data['meta'] is Map<String, dynamic>
          ? data['meta'] as Map<String, dynamic>
          : nestedData ?? data;

      currentPage =
          int.tryParse(meta['current_page']?.toString() ?? '') ?? requestedPage;
      lastPage = int.tryParse(meta['last_page']?.toString() ?? '');
      total = int.tryParse(meta['total']?.toString() ?? '');

      final links = data['links'];
      if (links is Map<String, dynamic>) {
        hasNextPage = links['next'] != null;
      } else if (meta['next_page_url'] != null) {
        hasNextPage = true;
      }
    } else if (data is List) {
      candidates = data
          .whereType<Map<String, dynamic>>()
          .map(CandidateModel.fromJson)
          .toList();
    }

    final bool hasMore;
    if (hasNextPage != null) {
      hasMore = hasNextPage;
    } else if (lastPage != null) {
      hasMore = currentPage < lastPage;
    } else {
      hasMore = candidates.isNotEmpty && candidates.length >= requestedPerPage;
    }

    return PaginatedCandidatesModel(
      candidates: candidates,
      currentPage: currentPage,
      lastPage: lastPage,
      total: total,
      hasMore: hasMore,
    );
  }

  PaginatedCandidatesEntity toEntity() => PaginatedCandidatesEntity(
    candidates: candidates,
    currentPage: currentPage,
    lastPage: lastPage,
    total: total,
    hasMore: hasMore,
  );
}
