import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:m_kemet/core/network/request_cancellation.dart';
import 'package:m_kemet/features/job_seeker/domain/entities/profile/candidate_document_entity.dart';
import 'package:m_kemet/features/job_seeker/domain/entities/shared/job_seeker_failure.dart';
import 'package:m_kemet/features/job_seeker/domain/repositories/job_seeker_repository.dart';
import 'package:m_kemet/features/job_seeker/domain/usecases/shared/job_seeker_usecase.dart';

part 'upload_candidate_video_usecase.freezed.dart';

@freezed
abstract class UploadCandidateVideoParams with _$UploadCandidateVideoParams {
  const factory UploadCandidateVideoParams({
    required String filePath,
    int? durationSeconds,
    UploadProgressCallback? onProgress,
    RequestCancellation? cancellation,
  }) = _UploadCandidateVideoParams;
}

class UploadCandidateVideoUseCase
    implements
        JobSeekerUseCase<CandidateDocumentEntity, UploadCandidateVideoParams> {
  final JobSeekerRepository repository;

  const UploadCandidateVideoUseCase(this.repository);

  @override
  Future<Either<JobSeekerFailure, CandidateDocumentEntity>> call(
    UploadCandidateVideoParams params,
  ) => repository.uploadIntroVideo(
    filePath: params.filePath,
    durationSeconds: params.durationSeconds,
    onProgress: params.onProgress,
    cancellation: params.cancellation,
  );
}
