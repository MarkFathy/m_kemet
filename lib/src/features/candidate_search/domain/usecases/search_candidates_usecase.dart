import 'package:dio/dio.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:m_kemet/src/core/error/failure.dart';
import 'package:m_kemet/src/core/usecases/usecase.dart';
import 'package:m_kemet/src/features/candidate_search/domain/entities/paginated_candidates_entity.dart';
import 'package:m_kemet/src/features/candidate_search/domain/repositories/candidate_search_repository.dart';

part 'search_candidates_usecase.freezed.dart';

@freezed
abstract class SearchCandidatesParams with _$SearchCandidatesParams {
  const factory SearchCandidatesParams({
    required String query,
    @Default(1) int page,
  }) = _SearchCandidatesParams;
}

class SearchCandidatesUseCase
    implements BaseUseCase<PaginatedCandidatesEntity, SearchCandidatesParams> {
  final CandidateSearchRepository repository;

  SearchCandidatesUseCase(this.repository);

  @override
  Future<Either<Failure, PaginatedCandidatesEntity>> call(
    SearchCandidatesParams params, {
    CancelToken? cancelToken,
  }) => repository.searchCandidates(
    params.query,
    page: params.page,
    cancelToken: cancelToken,
  );
}
