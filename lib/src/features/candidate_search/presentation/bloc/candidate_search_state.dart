import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:m_kemet/src/features/auth/domain/entities/country_entity.dart';
import 'package:m_kemet/src/features/candidate_search/domain/entities/candidate_search_filter_entity.dart';
import 'package:m_kemet/src/features/company/domain/entities/candidate_entity.dart';
import 'package:m_kemet/src/features/job_seeker/domain/entities/profession_entity.dart';

part 'candidate_search_state.freezed.dart';

enum CandidateSearchStatus { initial, loading, success, failure }

@freezed
abstract class CandidateSearchState with _$CandidateSearchState {
  const factory CandidateSearchState({
    @Default(CandidateSearchStatus.initial) CandidateSearchStatus status,
    @Default(<CandidateEntity>[]) List<CandidateEntity> candidates,
    String? errorMessage,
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
