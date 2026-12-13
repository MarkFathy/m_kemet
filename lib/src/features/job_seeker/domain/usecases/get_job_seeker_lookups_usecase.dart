import 'dart:async';

import 'package:fpdart/fpdart.dart';
import 'package:m_kemet/src/core/error/exceptions.dart';
import 'package:m_kemet/src/core/error/failure.dart';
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

  Future<Either<Failure, JobSeekerLookupsResult>> call() async {
    final cached = _cachedLookups;
    if (cached != null) return Right(cached);

    try {
      // Lookups are independent; run them in parallel instead of five
      // sequential round-trips.
      final (
        professionsRes,
        expLevelsRes,
        qualificationsRes,
        countriesRes,
        gendersRes,
      ) = await (
        repository.getProfessions(),
        repository.getExperienceLevels(),
        repository.getQualifications(),
        repository.getCountries(),
        repository.getGenders(),
      ).wait;

      var professions = <ProfessionEntity>[];
      var expLevels = <ExperienceLevelEntity>[];
      var qualifications = <QualificationEntity>[];
      var countries = <CountryEntity>[];
      var genders = <GenderEntity>[];

      professionsRes.fold((_) => null, (data) => professions = data);
      expLevelsRes.fold((_) => null, (data) => expLevels = data);
      qualificationsRes.fold((_) => null, (data) => qualifications = data);
      countriesRes.fold((_) => null, (data) => countries = data);
      gendersRes.fold((_) => null, (data) => genders = data);

      final result = JobSeekerLookupsResult(
        professions: professions,
        experienceLevels: expLevels,
        qualifications: qualifications,
        countries: countries,
        genders: genders,
      );
      _cachedLookups = result;
      return Right(result);
    } on Object catch (e) {
      return Left(ServerFailure(ServerException(500, e.toString(), null)));
    }
  }
}
