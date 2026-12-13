import 'package:dio/dio.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:m_kemet/src/core/error/failure.dart';
import 'package:m_kemet/src/core/usecases/usecase.dart';
import 'package:m_kemet/src/features/candidate_search/domain/entities/candidate_search_filter_entity.dart';
import 'package:m_kemet/src/features/candidate_search/domain/entities/paginated_candidates_entity.dart';
import 'package:m_kemet/src/features/candidate_search/domain/repositories/candidate_search_repository.dart';

part 'filter_candidates_usecase.freezed.dart';

@freezed
abstract class FilterCandidatesParams with _$FilterCandidatesParams {
  const factory FilterCandidatesParams({
    required CandidateSearchFilterEntity filter,
    @Default(1) int page,
  }) = _FilterCandidatesParams;
}

class FilterCandidatesUseCase
    implements BaseUseCase<PaginatedCandidatesEntity, FilterCandidatesParams> {
  final CandidateSearchRepository repository;

  FilterCandidatesUseCase(this.repository);

  @override
  Future<Either<Failure, PaginatedCandidatesEntity>> call(
    FilterCandidatesParams params, {
    CancelToken? cancelToken,
  }) => repository.filterCandidates(
    params.filter,
    page: params.page,
    cancelToken: cancelToken,
  );
}
