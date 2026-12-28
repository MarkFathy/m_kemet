import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:m_kemet/core/network/request_cancellation.dart';
import 'package:m_kemet/features/candidate_search/domain/entities/search/candidate_search_filter_entity.dart';
import 'package:m_kemet/features/candidate_search/domain/entities/search/paginated_candidates_entity.dart';
import 'package:m_kemet/features/candidate_search/domain/entities/shared/candidate_search_failure.dart';
import 'package:m_kemet/features/candidate_search/domain/repositories/candidate_search_repository.dart';
import 'package:m_kemet/features/candidate_search/domain/usecases/shared/candidate_search_usecase.dart';

part 'filter_candidates_usecase.freezed.dart';

@freezed
abstract class FilterCandidatesParams with _$FilterCandidatesParams {
  const factory FilterCandidatesParams({
    required CandidateSearchFilterEntity filter,
    @Default(1) int page,
    RequestCancellation? cancellation,
  }) = _FilterCandidatesParams;
}

class FilterCandidatesUseCase
    implements
        CandidateSearchUseCase<
          PaginatedCandidatesEntity,
          FilterCandidatesParams
        > {
  final CandidateSearchRepository repository;

  const FilterCandidatesUseCase(this.repository);

  @override
  Future<Either<CandidateSearchFailure, PaginatedCandidatesEntity>> call(
    FilterCandidatesParams params,
  ) => repository.filterCandidates(
    params.filter,
    page: params.page,
    cancellation: params.cancellation,
  );
}
