import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:m_kemet/src/features/company/domain/entities/candidate_entity.dart';

part 'paginated_candidates_entity.freezed.dart';

@freezed
abstract class PaginatedCandidatesEntity with _$PaginatedCandidatesEntity {
  const factory PaginatedCandidatesEntity({
    required List<CandidateEntity> candidates,
    required int currentPage,
    required bool hasMore,
    int? lastPage,
    int? total,
  }) = _PaginatedCandidatesEntity;
}
