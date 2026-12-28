import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:m_kemet/shared/domain/entities/country_entity.dart';
import 'package:m_kemet/shared/domain/entities/profession_entity.dart';

part 'candidate_search_lookups_entity.freezed.dart';

@freezed
abstract class CandidateSearchLookupsEntity
    with _$CandidateSearchLookupsEntity {
  const factory CandidateSearchLookupsEntity({
    required List<CountryEntity> topCountries,
    required List<ProfessionEntity> popularProfessions,
  }) = _CandidateSearchLookupsEntity;
}
