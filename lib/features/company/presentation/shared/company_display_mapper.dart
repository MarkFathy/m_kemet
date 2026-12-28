import 'package:m_kemet/features/company/domain/entities/requests/company_contact_request_entity.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:m_kemet/shared/domain/entities/candidate_entity.dart';
import 'package:material_ui/material_ui.dart';

enum ContactRequestBadgeKind { pending, approved, rejected }

extension CompanyContactRequestDisplay on CompanyContactRequestEntity {
  String get displayCode =>
      (code != null && code!.isNotEmpty) ? code! : '#$id';

  String get displayDate => (requestDate?.isNotEmpty ?? false)
      ? requestDate!
      : ((createdAt?.isNotEmpty ?? false) ? createdAt!.split('T').first : '');

  ContactRequestBadgeKind get badgeKind {
    final normalized = status.toLowerCase();
    if (normalized == 'accepted' || normalized == 'approved') {
      return ContactRequestBadgeKind.approved;
    }
    if (normalized == 'rejected' ||
        normalized == 'declined' ||
        normalized == 'refused') {
      return ContactRequestBadgeKind.rejected;
    }
    return ContactRequestBadgeKind.pending;
  }

  String localizedStatusLabel(BuildContext context) {
    if (statusLabel.isNotEmpty) return statusLabel;
    final s = S.of(context);
    return switch (badgeKind) {
      ContactRequestBadgeKind.approved => s.statusApproved,
      ContactRequestBadgeKind.rejected => s.statusRejected,
      ContactRequestBadgeKind.pending => s.statusPending,
    };
  }
}

extension CandidateDetailDisplay on CandidateEntity {
  String localizedExperience(BuildContext context) {
    final raw = experienceYears.trim();
    final isNumeric = RegExp(r'^\d+([.,]\d+)?$').hasMatch(raw);
    return isNumeric ? '$raw ${S.of(context).yearsOld}' : raw;
  }

  String localizedGender(BuildContext context) {
    final s = S.of(context);
    if (gender == 'ذكر' || gender == 'male') return s.male;
    if (gender == 'أنثى' || gender == 'female') return s.female;
    return gender;
  }
}
