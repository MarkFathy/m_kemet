import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:m_kemet/features/candidate_search/domain/entities/search/candidate_search_filter_entity.dart';
import 'package:m_kemet/features/candidate_search/domain/entities/shared/candidate_search_failure.dart';
import 'package:m_kemet/shared/domain/entities/candidate_entity.dart';
import 'package:m_kemet/shared/domain/entities/country_entity.dart';
import 'package:m_kemet/shared/domain/entities/profession_entity.dart';

part 'candidate_search_state.freezed.dart';

enum CandidateSearchStatus { initial, loading, success, failure }

@freezed
abstract class CandidateSearchState with _$CandidateSearchState {
  const factory CandidateSearchState({
    @Default(CandidateSearchStatus.initial) CandidateSearchStatus status,
    @Default(<CandidateEntity>[]) List<CandidateEntity> candidates,
    CandidateSearchFailure? failure,
    CandidateSearchFailure? loadMoreFailure,
    @Default(CandidateSearchFilterEntity())
    CandidateSearchFilterEntity activeFilter,
    @Default(<CountryEntity>[]) List<CountryEntity> topCountries,
    @Default(<ProfessionEntity>[]) List<ProfessionEntity> popularProfessions,
    @Default(false) bool lookupsLoading,
    @Default(1) int currentPage,
    @Default(true) bool hasMore,
    @Default(false) bool isLoadingMore,
    int? totalCandidates,
  }) = _CandidateSearchState;
}
