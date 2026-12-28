import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:m_kemet/core/network/request_cancellation.dart';
import 'package:m_kemet/features/candidate_search/domain/entities/search/paginated_candidates_entity.dart';
import 'package:m_kemet/features/candidate_search/domain/entities/shared/candidate_search_failure.dart';
import 'package:m_kemet/features/candidate_search/domain/repositories/candidate_search_repository.dart';
import 'package:m_kemet/features/candidate_search/domain/usecases/shared/candidate_search_usecase.dart';

part 'search_candidates_usecase.freezed.dart';

@freezed
abstract class SearchCandidatesParams with _$SearchCandidatesParams {
  const factory SearchCandidatesParams({
    required String query,
    @Default(1) int page,
    RequestCancellation? cancellation,
  }) = _SearchCandidatesParams;
}

class SearchCandidatesUseCase
    implements
        CandidateSearchUseCase<
          PaginatedCandidatesEntity,
          SearchCandidatesParams
        > {
  final CandidateSearchRepository repository;

  const SearchCandidatesUseCase(this.repository);

  @override
  Future<Either<CandidateSearchFailure, PaginatedCandidatesEntity>> call(
    SearchCandidatesParams params,
  ) => repository.searchCandidates(
    params.query,
    page: params.page,
    cancellation: params.cancellation,
  );
}
