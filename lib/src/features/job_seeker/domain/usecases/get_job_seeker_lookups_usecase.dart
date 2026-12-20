import 'dart:async';

import 'package:fpdart/fpdart.dart';
import 'package:m_kemet/src/core/error/exceptions.dart';
import 'package:m_kemet/src/core/error/failure.dart';
import 'package:m_kemet/src/core/storage/cache_service.dart';
import 'package:m_kemet/src/features/auth/domain/entities/country_entity.dart';
import 'package:m_kemet/src/features/auth/domain/entities/gender_entity.dart';
import 'package:m_kemet/src/features/job_seeker/domain/entities/experience_level_entity.dart';
import 'package:m_kemet/src/features/job_seeker/domain/entities/profession_entity.dart';
import 'package:m_kemet/src/features/job_seeker/domain/entities/qualification_entity.dart';
import 'package:m_kemet/src/features/job_seeker/domain/repositories/job_seeker_repository.dart';

class JobSeekerLookupsResult {
  final List<ProfessionEntity> professions;
  final List<ExperienceLevelEntity> experienceLevels;
  final List<QualificationEntity> qualifications;
  final List<CountryEntity> countries;
  final List<GenderEntity> genders;

  const JobSeekerLookupsResult({
    required this.professions,
    required this.experienceLevels,
    required this.qualifications,
    required this.countries,
    required this.genders,
  });
}

class GetJobSeekerLookupsUseCase {
  final JobSeekerRepository repository;

  GetJobSeekerLookupsUseCase(this.repository);

  JobSeekerLookupsResult? _cachedLookups;
  String? _cachedLanguage;

  void invalidateCache() {
    _cachedLookups = null;
    _cachedLanguage = null;
  }

  Future<Either<Failure, JobSeekerLookupsResult>> call() async {
    final currentLang = (CacheStorage.read('app_language') as String?) ?? 'ar';
    final cached = _cachedLookups;
    if (cached != null && _cachedLanguage == currentLang) {
      return Right(cached);
    }

    try {
      // Required lookups run in parallel; fail fast if any returns Left so the
      // UI shows a retry screen instead of an empty broken form.
      final (
        professionsRes,
        expLevelsRes,
        qualificationsRes,
        countriesRes,
      ) = await (
        repository.getProfessions(),
        repository.getExperienceLevels(),
        repository.getQualifications(),
        repository.getCountries(),
      ).wait;

      Failure? firstFailure;
      var professions = <ProfessionEntity>[];
      var expLevels = <ExperienceLevelEntity>[];
      var qualifications = <QualificationEntity>[];
      var countries = <CountryEntity>[];

      professionsRes.fold(
        (f) => firstFailure ??= f,
        (data) => professions = data,
      );
      expLevelsRes.fold(
        (f) => firstFailure ??= f,
        (data) => expLevels = data,
      );
      qualificationsRes.fold(
        (f) => firstFailure ??= f,
        (data) => qualifications = data,
      );
      countriesRes.fold(
        (f) => firstFailure ??= f,
        (data) => countries = data,
      );

      if (firstFailure != null) {
        return Left(firstFailure!);
      }

      final result = JobSeekerLookupsResult(
        professions: professions,
        experienceLevels: expLevels,
        qualifications: qualifications,
        countries: countries,
        genders: const [],
      );
      _cachedLookups = result;
      _cachedLanguage = currentLang;
      return Right(result);
    } on Object catch (e) {
      return Left(ServerFailure(ServerException(500, e.toString(), null)));
    }
  }
}
