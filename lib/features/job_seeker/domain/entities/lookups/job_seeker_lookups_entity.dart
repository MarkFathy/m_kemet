import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:m_kemet/features/job_seeker/domain/entities/lookups/experience_level_entity.dart';
import 'package:m_kemet/features/job_seeker/domain/entities/lookups/qualification_entity.dart';
import 'package:m_kemet/shared/domain/entities/country_entity.dart';
import 'package:m_kemet/shared/domain/entities/profession_entity.dart';

part 'job_seeker_lookups_entity.freezed.dart';

/// Pure domain aggregate holding the 4 required job-seeker lookup lists.
/// Uses shared domain entities (`ProfessionEntity`, `CountryEntity`) — never
/// `shared/data/models`.
@freezed
abstract class JobSeekerLookupsEntity with _$JobSeekerLookupsEntity {
  const factory JobSeekerLookupsEntity({
    required List<ProfessionEntity> professions,
    required List<ExperienceLevelEntity> experienceLevels,
    required List<QualificationEntity> qualifications,
    required List<CountryEntity> countries,
  }) = _JobSeekerLookupsEntity;
}
