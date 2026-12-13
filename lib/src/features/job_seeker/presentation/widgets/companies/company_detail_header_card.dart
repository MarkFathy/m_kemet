import 'package:m_kemet/generated/l10n.dart';
import 'package:m_kemet/src/config/res/color_manager.dart';
import 'package:m_kemet/src/config/res/font_manager.dart';
import 'package:m_kemet/src/config/res/text_style_extensions.dart';
import 'package:m_kemet/src/core/extensions/sized_box_helper.dart';
import 'package:m_kemet/src/features/job_seeker/domain/entities/company_listing_entity.dart';
import 'package:material_ui/material_ui.dart';

class CompanyDetailHeaderCard extends StatelessWidget {
  final CompanyListingEntity company;

  const CompanyDetailHeaderCard({required this.company, super.key});

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final industry = company.industry?.trim();
    final createdDate = company.formattedCreatedDate;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.whiteColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.borderGrey),
      ),
      child: Row(
        children: [
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              color: AppColors.softBlueBg,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(
              Icons.business_rounded,
              color: AppColors.darkNavy,
              size: 30,
            ),
          ),
          14.szW,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  company.companyName.isNotEmpty
                      ? company.companyName
                      : s.companyAccount,
                  style: getTextStyle().darkNavy.w700.s18,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                if (industry != null && industry.isNotEmpty) ...[
                  4.szH,
                  Text(
                    industry,
                    style: getTextStyle().steelBlue.w600.s13,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
                if (createdDate != null) ...[
                  6.szH,
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(
                        Icons.calendar_today_outlined,
                        size: 13,
                        color: AppColors.greyColor,
                      ),
                      6.szW,
                      Flexible(
                        child: Text(
                          '${s.companyPostedAtLabel}: $createdDate',
                          style: getTextStyle().greyColor.w400.s12,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
