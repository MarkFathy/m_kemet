import 'package:m_kemet/generated/l10n.dart';
import 'package:m_kemet/src/core/extensions/context_extension.dart';
import 'package:m_kemet/src/core/extensions/sized_box_helper.dart';
import 'package:m_kemet/src/core/navigation/named_routes.dart';
import 'package:m_kemet/src/core/navigation/navigator.dart';
import 'package:m_kemet/src/core/services/session_manager.dart';
import 'package:m_kemet/src/core/theme/color_manager.dart';
import 'package:m_kemet/src/core/widgets/buttons/custom_button.dart';
import 'package:m_kemet/src/core/widgets/display/status_badge.dart';
import 'package:m_kemet/src/features/job_seeker/domain/entities/candidate_document_entity.dart';
import 'package:material_ui/material_ui.dart';

class RejectedStatusCard extends StatelessWidget {
  /// Documents with per-document rejection reasons from the backend
  final List<CandidateDocumentEntity> documents;

  const RejectedStatusCard({super.key, this.documents = const []});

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
            decoration: const BoxDecoration(
              color: AppColors.errorBg,
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.cancel_rounded,
              color: AppColors.errorRed,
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
            style: context.textTheme.titleLarge?.copyWith(fontSize: 18),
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
                    children: [
                      const Icon(
                        Icons.report_problem_outlined,
                        color: AppColors.errorRed,
                        size: 18,
                      ),
                      8.szW,
                      Expanded(
                        child: Text(
                          S.of(context).rejectionReasonTitle,
                          style: context.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700, 
                            color: context.colors.error,
                          ),
                        ),
                      ),
                    ],
                  ),
                  12.szH,
                  ...rejectedDocs.map(
                    (doc) => _buildDocRejectionRow(context, doc),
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
                children: [
                  const Icon(
                    Icons.info_outline_rounded,
                    color: AppColors.errorRed,
                    size: 18,
                  ),
                  10.szW,
                  Expanded(
                    child: Text(
                      S.of(context).rejectionReasonSample,
                      style: context.textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w500, 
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
            onPressed: () async {
              await SessionManager.setJobSeekerProfileCompleted(false);
              await Go.offAllNamed(NamedRoutes.jobSeekerProfileSetup);
            },
            backgroundColor: context.colors.error,
          ),
        ],
      ),
    );
  }

  Widget _buildDocRejectionRow(
    BuildContext context,
    CandidateDocumentEntity doc,
  ) => Padding(
    padding: const EdgeInsets.only(bottom: 10),
    child: Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: context.colors.onPrimary,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: context.colors.error.withValues(alpha: 0.2)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: context.colors.errorContainer,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              _docIcon(doc.documentType),
              color: context.colors.error,
              size: 16,
            ),
          ),
          10.szW,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _docLabel(context, doc.documentType),
                  style: context.textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w700, 
                    color: context.colors.primary,
                  ),
                ),
                4.szH,
                Text(
                  doc.rejectionReason!,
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
    ),
  );
}
