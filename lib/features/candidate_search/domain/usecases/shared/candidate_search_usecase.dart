import 'package:fpdart/fpdart.dart';
import 'package:m_kemet/features/candidate_search/domain/entities/shared/candidate_search_failure.dart';

abstract interface class CandidateSearchUseCase<T, Params> {
  Future<Either<CandidateSearchFailure, T>> call(Params params);
}

abstract interface class CandidateSearchNoParamsUseCase<T> {
  Future<Either<CandidateSearchFailure, T>> call();
}
