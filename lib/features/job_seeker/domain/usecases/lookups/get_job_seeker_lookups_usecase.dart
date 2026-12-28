import 'package:fpdart/fpdart.dart';
import 'package:m_kemet/features/job_seeker/domain/entities/lookups/job_seeker_lookups_entity.dart';
import 'package:m_kemet/features/job_seeker/domain/entities/shared/job_seeker_failure.dart';
import 'package:m_kemet/features/job_seeker/domain/repositories/job_seeker_repository.dart';
import 'package:m_kemet/features/job_seeker/domain/usecases/shared/job_seeker_usecase.dart';

class GetJobSeekerLookupsUseCase
    implements JobSeekerNoParamsUseCase<JobSeekerLookupsEntity> {
  final JobSeekerRepository repository;

  const GetJobSeekerLookupsUseCase(this.repository);

  void invalidateCache() => repository.invalidateLookupsCache();

  @override
  Future<Either<JobSeekerFailure, JobSeekerLookupsEntity>> call() =>
      repository.getLookups();
}
