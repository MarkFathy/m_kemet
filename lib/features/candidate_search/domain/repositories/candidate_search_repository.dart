import 'package:fpdart/fpdart.dart';
import 'package:m_kemet/core/network/request_cancellation.dart';
import 'package:m_kemet/features/candidate_search/domain/entities/lookups/candidate_search_lookups_entity.dart';
import 'package:m_kemet/features/candidate_search/domain/entities/search/candidate_search_filter_entity.dart';
import 'package:m_kemet/features/candidate_search/domain/entities/search/paginated_candidates_entity.dart';
import 'package:m_kemet/features/candidate_search/domain/entities/shared/candidate_search_failure.dart';
import 'package:m_kemet/shared/domain/entities/country_entity.dart';
import 'package:m_kemet/shared/domain/entities/profession_entity.dart';

abstract interface class CandidateSearchRepository {
  Future<Either<CandidateSearchFailure, PaginatedCandidatesEntity>>
  getInitialCandidates({int page = 1, RequestCancellation? cancellation});

  Future<Either<CandidateSearchFailure, PaginatedCandidatesEntity>>
  searchCandidates(
    String query, {
    int page = 1,
    RequestCancellation? cancellation,
  });

  Future<Either<CandidateSearchFailure, PaginatedCandidatesEntity>>
  filterCandidates(
    CandidateSearchFilterEntity filter, {
    int page = 1,
    RequestCancellation? cancellation,
  });

  Future<Either<CandidateSearchFailure, List<CountryEntity>>> getTopCountries();

  Future<Either<CandidateSearchFailure, List<ProfessionEntity>>>
  getPopularProfessions();

  Future<Either<CandidateSearchFailure, CandidateSearchLookupsEntity>>
  getLookups();

  void invalidateLookupsCache();
}
