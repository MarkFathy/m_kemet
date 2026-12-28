import 'package:m_kemet/core/extensions/context_extension.dart';
import 'package:m_kemet/core/extensions/sized_box_helper.dart';
import 'package:m_kemet/core/widgets/buttons/custom_button.dart';
import 'package:m_kemet/core/widgets/display/status_badge.dart';
import 'package:m_kemet/features/job_seeker/domain/entities/profile/candidate_document_entity.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:material_ui/material_ui.dart';

class RejectedStatusCard extends StatelessWidget {
  /// Documents with per-document rejection reasons from the backend
  final List<CandidateDocumentEntity> documents;
  final VoidCallback? onResubmit;

  const RejectedStatusCard({
    super.key,
    this.documents = const [],
    this.onResubmit,
  });

  String _docLabel(BuildContext context, String type) {
    switch (type) {
      case 'personal_photo':
        return S.of(context).personalPhotoTitle;
      case 'national_id':
        return S.of(context).choiceNationalId;
      case 'passport':
        return S.of(context).choicePassport;
      case 'cv':
        return S.of(context).cvTitle;
      default:
        return type;
    }
  }

  IconData _docIcon(String type) {
    switch (type) {
      case 'personal_photo':
        return Icons.person_outline_rounded;
      case 'national_id':
        return Icons.badge_outlined;
      case 'passport':
        return Icons.airplane_ticket_outlined;
      case 'cv':
        return Icons.description_outlined;
      default:
        return Icons.insert_drive_file_outlined;
    }
  }

  @override
  Widget build(BuildContext context) {
    final rejectedDocs = documents
        .where(
          (d) =>
              !d.isApproved &&
              d.rejectionReason != null &&
              d.rejectionReason!.trim().isNotEmpty,
        )
        .toList();

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: context.colors.onPrimary,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: context.colors.error.withValues(alpha: 0.35)),
      ),
      child: Column(
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: context.colors.errorContainer,
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.cancel_rounded,
              color: context.colors.error,
              size: 32,
            ),
          ),
          14.szH,
          StatusBadge(
            label: S.of(context).statusRejected,
            color: context.colors.error,
            bgColor: context.colors.errorContainer,
          ),
          14.szH,
          Text(
            S.of(context).rejectedHeaderTitle,
            textAlign: TextAlign.center,
            style: context.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          6.szH,
          Text(
            S.of(context).rejectedHeaderDesc,
            textAlign: TextAlign.center,
            style: context.textTheme.labelLarge?.copyWith(color: context.colors.onSurfaceVariant, fontWeight: FontWeight.w400, height: 1.5),
          ),
          20.szH,
          if (rejectedDocs.isNotEmpty) ...[
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: context.colors.errorContainer,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: context.colors.error.withValues(alpha: 0.3),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    spacing: 8,
                    children: [
                      Icon(
                        Icons.report_problem_outlined,
                        color: context.colors.error,
                        size: 18,
                      ),
                      Expanded(
                        child: Text(
                          S.of(context).rejectionReasonTitle,
                          style: context.textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.w700,
                            color: context.colors.error,
                          ),
                        ),
                      ),
                    ],
                  ),
                  12.szH,
                  ...rejectedDocs.map(
                    (doc) => _DocRejectionRow(
                      icon: _docIcon(doc.documentType),
                      label: _docLabel(context, doc.documentType),
                      reason: doc.rejectionReason!,
                    ),
                  ),
                ],
              ),
            ),
            20.szH,
          ] else ...[
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: context.colors.errorContainer,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: context.colors.error.withValues(alpha: 0.3),
                ),
              ),
              child: Row(
                spacing: 10,
                children: [
                  Icon(
                    Icons.info_outline_rounded,
                    color: context.colors.error,
                    size: 18,
                  ),
                  Expanded(
                    child: Text(
                      S.of(context).rejectionReasonSample,
                      style: context.textTheme.labelLarge?.copyWith(
                        fontWeight: FontWeight.w500,
                        color: context.colors.error,
                        height: 1.5,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            20.szH,
          ],
          CustomButton(
            text: S.of(context).resubmitRequest,
            onPressed: onResubmit ?? () {},
            backgroundColor: context.colors.error,
          ),
        ],
      ),
    );
  }
}

class _DocRejectionRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String reason;

  const _DocRejectionRow({
    required this.icon,
    required this.label,
    required this.reason,
  });

  @override
  Widget build(BuildContext context) => Container(
    margin: const EdgeInsets.only(bottom: 10),
    padding: const EdgeInsets.all(12),
    decoration: BoxDecoration(
      color: context.colors.onPrimary,
      borderRadius: BorderRadius.circular(12),
      border: Border.all(color: context.colors.error.withValues(alpha: 0.2)),
    ),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 10,
      children: [
        Container(
          padding: const EdgeInsets.all(6),
          decoration: BoxDecoration(
            color: context.colors.errorContainer,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, color: context.colors.error, size: 16),
        ),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 4,
            children: [
              Text(
                label,
                style: context.textTheme.labelLarge?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: context.colors.primary,
                ),
              ),
              Text(
                reason,
                style: context.textTheme.bodySmall?.copyWith(
                  color: context.colors.error,
                  height: 1.4,
                ),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}
