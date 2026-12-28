import 'package:freezed_annotation/freezed_annotation.dart';

part 'candidate_document_entity.freezed.dart';

@freezed
abstract class CandidateDocumentEntity with _$CandidateDocumentEntity {
  const factory CandidateDocumentEntity({
    required int id,
    required String documentType,
    String? filePath,
    String? originalName,
    String? mimeType,
    int? fileSize,
    String? fileUrl,
    @Default(true) bool isApproved,
    String? rejectionReason,
  }) = _CandidateDocumentEntity;
}
