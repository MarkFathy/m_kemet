import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:m_kemet/core/network/request_cancellation.dart';
import 'package:m_kemet/features/candidate_search/domain/entities/search/paginated_candidates_entity.dart';
import 'package:m_kemet/features/candidate_search/domain/entities/shared/candidate_search_failure.dart';
import 'package:m_kemet/features/candidate_search/domain/repositories/candidate_search_repository.dart';
import 'package:m_kemet/features/candidate_search/domain/usecases/shared/candidate_search_usecase.dart';

part 'get_initial_candidates_usecase.freezed.dart';

@freezed
abstract class GetInitialCandidatesParams with _$GetInitialCandidatesParams {
  const factory GetInitialCandidatesParams({
    @Default(1) int page,
    RequestCancellation? cancellation,
  }) = _GetInitialCandidatesParams;
}

class GetInitialCandidatesUseCase
    implements
        CandidateSearchUseCase<
          PaginatedCandidatesEntity,
          GetInitialCandidatesParams
        > {
  final CandidateSearchRepository repository;

  const GetInitialCandidatesUseCase(this.repository);

  @override
  Future<Either<CandidateSearchFailure, PaginatedCandidatesEntity>> call(
    GetInitialCandidatesParams params,
  ) => repository.getInitialCandidates(
    page: params.page,
    cancellation: params.cancellation,
  );
}
