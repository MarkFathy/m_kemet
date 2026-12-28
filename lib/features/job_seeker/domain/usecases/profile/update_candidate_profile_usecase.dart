import 'package:fpdart/fpdart.dart';
import 'package:m_kemet/features/job_seeker/domain/entities/profile/candidate_profile_detail_entity.dart';
import 'package:m_kemet/features/job_seeker/domain/entities/profile/update_candidate_profile_params.dart';
import 'package:m_kemet/features/job_seeker/domain/entities/shared/job_seeker_failure.dart';
import 'package:m_kemet/features/job_seeker/domain/repositories/job_seeker_repository.dart';
import 'package:m_kemet/features/job_seeker/domain/usecases/shared/job_seeker_usecase.dart';

class UpdateCandidateProfileUseCase
    implements
        JobSeekerUseCase<
          CandidateProfileDetailEntity,
          UpdateCandidateProfileParams
        > {
  final JobSeekerRepository repository;

  const UpdateCandidateProfileUseCase(this.repository);

  @override
  Future<Either<JobSeekerFailure, CandidateProfileDetailEntity>> call(
    UpdateCandidateProfileParams params,
  ) => repository.updateCandidateProfile(params);
}
