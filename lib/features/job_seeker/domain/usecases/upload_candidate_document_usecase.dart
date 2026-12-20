import 'dart:io';

import 'package:fpdart/fpdart.dart';
import 'package:m_kemet/core/error/failure.dart';
import 'package:m_kemet/features/job_seeker/domain/entities/candidate_document_entity.dart';
import 'package:m_kemet/features/job_seeker/domain/repositories/job_seeker_repository.dart';

class UploadCandidateDocumentUseCase {
  final JobSeekerRepository repository;

  UploadCandidateDocumentUseCase(this.repository);

  Future<Either<Failure, CandidateDocumentEntity>> call({
    required String documentType,
    required File file,
    void Function(int sent, int total)? onSendProgress,
  }) => repository.uploadDocument(
    documentType: documentType,
    file: file,
    onSendProgress: onSendProgress,
  );
}
