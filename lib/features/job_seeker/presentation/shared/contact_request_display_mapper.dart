import 'package:m_kemet/features/job_seeker/domain/entities/contact_requests/contact_request_entity.dart';

extension ContactRequestDisplay on ContactRequestEntity {
  String? get formattedDate {
    final raw = createdAt?.trim();
    if (raw == null || raw.isEmpty) return null;
    return raw.split('T').first;
  }
}
