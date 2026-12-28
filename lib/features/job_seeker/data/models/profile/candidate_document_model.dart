import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:m_kemet/features/job_seeker/domain/entities/profile/candidate_document_entity.dart';

part 'candidate_document_model.freezed.dart';

@Freezed(fromJson: false, toJson: false)
abstract class CandidateDocumentModel with _$CandidateDocumentModel {
  const CandidateDocumentModel._();

  const factory CandidateDocumentModel({
    required int id,
    required String documentType,
    String? filePath,
    String? originalName,
    String? mimeType,
    int? fileSize,
    String? fileUrl,
    @Default(true) bool isApproved,
    String? rejectionReason,
  }) = _CandidateDocumentModel;

  factory CandidateDocumentModel.fromJson(Map<String, dynamic> json) =>
      CandidateDocumentModel(
        id: json['id'] is int
            ? json['id'] as int
            : int.tryParse(json['id']?.toString() ?? '0') ?? 0,
        documentType:
            json['document_type']?.toString() ?? json['type']?.toString() ?? '',
        filePath: json['file_path']?.toString() ?? json['path']?.toString(),
        originalName:
            json['original_name']?.toString() ?? json['file_name']?.toString(),
        mimeType: json['mime_type']?.toString(),
        fileSize: json['file_size'] is int
            ? json['file_size'] as int
            : int.tryParse(json['file_size']?.toString() ?? ''),
        fileUrl: json['file_url']?.toString() ?? json['url']?.toString(),
        isApproved: json['is_approved'] == true || json['is_approved'] == 1,
        rejectionReason: json['rejection_reason']?.toString(),
      );

  Map<String, dynamic> toJson() => {
    'id': id,
    'document_type': documentType,
    'file_path': filePath,
    'original_name': originalName,
    'mime_type': mimeType,
    'file_size': fileSize,
    'file_url': fileUrl,
    'is_approved': isApproved,
    'rejection_reason': rejectionReason,
  };

  CandidateDocumentEntity toEntity() => CandidateDocumentEntity(
    id: id,
    documentType: documentType,
    filePath: filePath,
    originalName: originalName,
    mimeType: mimeType,
    fileSize: fileSize,
    fileUrl: fileUrl,
    isApproved: isApproved,
    rejectionReason: rejectionReason,
  );
}
