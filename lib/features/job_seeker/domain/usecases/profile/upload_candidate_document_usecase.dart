import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:m_kemet/core/network/request_cancellation.dart';
import 'package:m_kemet/features/job_seeker/domain/entities/profile/candidate_document_entity.dart';
import 'package:m_kemet/features/job_seeker/domain/entities/shared/job_seeker_failure.dart';
import 'package:m_kemet/features/job_seeker/domain/repositories/job_seeker_repository.dart';
import 'package:m_kemet/features/job_seeker/domain/usecases/shared/job_seeker_usecase.dart';

part 'upload_candidate_document_usecase.freezed.dart';

@freezed
abstract class UploadCandidateDocumentParams
    with _$UploadCandidateDocumentParams {
  const factory UploadCandidateDocumentParams({
    required String documentType,
    required String filePath,
    UploadProgressCallback? onProgress,
    RequestCancellation? cancellation,
  }) = _UploadCandidateDocumentParams;
}

class UploadCandidateDocumentUseCase
    implements
        JobSeekerUseCase<
          CandidateDocumentEntity,
          UploadCandidateDocumentParams
        > {
  final JobSeekerRepository repository;

  const UploadCandidateDocumentUseCase(this.repository);

  @override
  Future<Either<JobSeekerFailure, CandidateDocumentEntity>> call(
    UploadCandidateDocumentParams params,
  ) => repository.uploadDocument(
    documentType: params.documentType,
    filePath: params.filePath,
    onProgress: params.onProgress,
    cancellation: params.cancellation,
  );
}
