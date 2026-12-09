import 'package:m_kemet/generated/l10n.dart';
import 'package:m_kemet/src/config/res/color_manager.dart';
import 'package:m_kemet/src/config/res/font_manager.dart';
import 'package:m_kemet/src/config/res/text_style_extensions.dart';
import 'package:m_kemet/src/core/extensions/sized_box_helper.dart';
import 'package:m_kemet/src/core/navigation/named_routes.dart';
import 'package:m_kemet/src/core/navigation/navigator.dart';
import 'package:m_kemet/src/core/services/session_manager.dart';
import 'package:m_kemet/src/core/widgets/buttons/custom_button.dart';
import 'package:m_kemet/src/core/widgets/status_badge.dart';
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
        color: AppColors.whiteColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.errorRed.withValues(alpha: 0.35)),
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
            color: AppColors.errorRed,
            bgColor: AppColors.errorBg,
          ),
          14.szH,
          Text(
            S.of(context).rejectedHeaderTitle,
            textAlign: TextAlign.center,
            style: getTextStyle().darkNavy.w700.s18,
          ),
          6.szH,
          Text(
            S.of(context).rejectedHeaderDesc,
            textAlign: TextAlign.center,
            style: getTextStyle().greyColor.w400.s13.copyWith(height: 1.5),
          ),
          20.szH,
          if (rejectedDocs.isNotEmpty) ...[
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: AppColors.errorBg,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: AppColors.errorRed.withValues(alpha: 0.3),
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
                          style: getTextStyle().w700.s14.copyWith(
                            color: AppColors.errorRed,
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
                color: AppColors.errorBg,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: AppColors.errorRed.withValues(alpha: 0.3),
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
                      style: getTextStyle().w500.s13.copyWith(
                        color: AppColors.errorRed,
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
            backgroundColor: AppColors.errorRed,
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
        color: AppColors.whiteColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.errorRed.withValues(alpha: 0.2)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: AppColors.errorBg,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              _docIcon(doc.documentType),
              color: AppColors.errorRed,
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
                  style: getTextStyle().w700.s13.copyWith(
                    color: AppColors.darkNavy,
                  ),
                ),
                4.szH,
                Text(
                  doc.rejectionReason!,
                  style: getTextStyle().w400.s12.copyWith(
                    color: AppColors.errorRed,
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
