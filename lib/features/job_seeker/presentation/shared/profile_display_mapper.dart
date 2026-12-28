import 'package:m_kemet/features/job_seeker/domain/entities/profile/candidate_document_entity.dart';
import 'package:m_kemet/features/job_seeker/domain/entities/profile/candidate_profile_detail_entity.dart';

extension CandidateProfileDisplay on CandidateProfileDetailEntity {
  String? resolveAvatarUrl(
    String? authAvatar, {
    CandidateDocumentEntity? uploadedPersonalPhoto,
  }) {
    final cleanAuth = authAvatar?.trim();
    if (cleanAuth != null && cleanAuth.isNotEmpty) return cleanAuth;
    final photoDoc =
        uploadedPersonalPhoto ??
        documents
            .where((d) => d.documentType == 'personal_photo')
            .firstOrNull;
    return photoDoc?.fileUrl ?? photoDoc?.filePath;
  }
}
