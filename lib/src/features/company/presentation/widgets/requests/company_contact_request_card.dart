import 'package:m_kemet/generated/l10n.dart';
import 'package:m_kemet/src/config/res/color_manager.dart';
import 'package:m_kemet/src/config/res/font_manager.dart';
import 'package:m_kemet/src/config/res/text_style_extensions.dart';
import 'package:m_kemet/src/core/extensions/sized_box_helper.dart';
import 'package:m_kemet/src/features/company/data/models/company_contact_request_model.dart';
import 'package:material_ui/material_ui.dart';

class CompanyContactRequestCard extends StatelessWidget {
  final CompanyContactRequestModel request;
  final VoidCallback? onViewProfile;

  const CompanyContactRequestCard({
    super.key,
    required this.request,
    this.onViewProfile,
  });

  @override
  Widget build(BuildContext context) {
    final codeText = (request.code != null && request.code!.isNotEmpty)
        ? request.code!
        : '#${request.id}';

    final dateText = request.requestDate?.isNotEmpty ?? false
        ? request.requestDate!
        : (request.createdAt?.isNotEmpty ?? false
              ? request.createdAt!.split('T').first
              : '');

    return InkWell(
      onTap: onViewProfile,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: AppColors.whiteColor,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.borderGrey),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Row 1: Request Code & Status Badge
            Wrap(
              spacing: 8,
              runSpacing: 8,
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.softBlueBg,
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(
                        Icons.tag_rounded,
                        size: 13,
                        color: AppColors.darkNavy,
                      ),
                      4.szW,
                      Text(codeText, style: getTextStyle().darkNavy.w600.s12),
                    ],
                  ),
                ),
                _buildStatusBadge(context),
              ],
            ),

            12.szH,

            // Candidate Name
            Text(
              request.name,
              style: getTextStyle().darkNavy.w600.s16,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),

            4.szH,

            // Profession
            Text(
              request.profession,
              style: getTextStyle().steelBlue.w600.s13,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),

            14.szH,
            const Divider(height: 1, color: AppColors.dividerGrey),
            10.szH,

            // Request Date
            if (dateText.isNotEmpty)
              Row(
                children: [
                  const Icon(
                    Icons.access_time_rounded,
                    size: 14,
                    color: AppColors.greyColor,
                  ),
                  6.szW,
                  Text(dateText, style: getTextStyle().greyColor.w500.s12),
                ],
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatusBadge(BuildContext context) {
    final status = request.status.toLowerCase();
    var bg = AppColors.warningBg;
    var color = AppColors.warningAmber;
    var icon = Icons.hourglass_empty_rounded;

    if (status == 'accepted' || status == 'approved') {
      bg = AppColors.successBg;
      color = AppColors.successGreen;
      icon = Icons.check_circle_rounded;
    } else if (status == 'rejected' ||
        status == 'declined' ||
        status == 'refused') {
      bg = AppColors.errorBg;
      color = AppColors.errorRed;
      icon = Icons.cancel_rounded;
    }

    final label = request.statusLabel.isNotEmpty
        ? request.statusLabel
        : (status == 'pending'
              ? S.of(context).statusPending
              : (status == 'accepted' || status == 'approved'
                    ? S.of(context).statusApproved
                    : S.of(context).statusRejected));

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 12, color: color),
          5.szW,
          Text(label, style: getTextStyle().w600.s11.copyWith(color: color)),
        ],
      ),
    );
  }
}
