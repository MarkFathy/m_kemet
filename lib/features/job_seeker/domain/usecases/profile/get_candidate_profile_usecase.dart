import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:m_kemet/core/network/request_cancellation.dart';
import 'package:m_kemet/features/job_seeker/domain/entities/profile/candidate_profile_detail_entity.dart';
import 'package:m_kemet/features/job_seeker/domain/entities/shared/job_seeker_failure.dart';
import 'package:m_kemet/features/job_seeker/domain/repositories/job_seeker_repository.dart';
import 'package:m_kemet/features/job_seeker/domain/usecases/shared/job_seeker_usecase.dart';

part 'get_candidate_profile_usecase.freezed.dart';

@freezed
abstract class GetCandidateProfileParams with _$GetCandidateProfileParams {
  const factory GetCandidateProfileParams({
    RequestCancellation? cancellation,
  }) = _GetCandidateProfileParams;
}

class GetCandidateProfileUseCase
    implements
        JobSeekerUseCase<
          CandidateProfileDetailEntity,
          GetCandidateProfileParams
        > {
  final JobSeekerRepository repository;

  const GetCandidateProfileUseCase(this.repository);

  @override
  Future<Either<JobSeekerFailure, CandidateProfileDetailEntity>> call([
    GetCandidateProfileParams params = const GetCandidateProfileParams(),
  ]) => repository.getCandidateProfile(cancellation: params.cancellation);
}
