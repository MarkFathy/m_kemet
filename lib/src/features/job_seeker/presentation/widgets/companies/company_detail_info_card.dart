import 'package:m_kemet/generated/l10n.dart';
import 'package:m_kemet/src/config/res/color_manager.dart';
import 'package:m_kemet/src/config/res/font_manager.dart';
import 'package:m_kemet/src/config/res/text_style_extensions.dart';
import 'package:m_kemet/src/core/extensions/sized_box_helper.dart';
import 'package:m_kemet/src/core/widgets/profile_detail_row.dart';
import 'package:m_kemet/src/features/job_seeker/domain/entities/company_listing_entity.dart';
import 'package:material_ui/material_ui.dart';

class CompanyDetailInfoCard extends StatelessWidget {
  final CompanyListingEntity company;

  const CompanyDetailInfoCard({required this.company, super.key});

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final rows = <_DetailRowData>[
      if (company.profession != null &&
          company.profession!.name.trim().isNotEmpty)
        _DetailRowData(
          icon: Icons.work_outline_rounded,
          iconColor: AppColors.darkNavy,
          bgColor: AppColors.softBlueBg,
          label: s.companyProfessionLabel,
          value: company.profession!.name.trim(),
        ),
      if (company.profession?.category != null &&
          company.profession!.category!.trim().isNotEmpty)
        _DetailRowData(
          icon: Icons.category_outlined,
          iconColor: AppColors.steelBlue,
          bgColor: AppColors.chipBg,
          label: s.companyCategoryLabel,
          value: company.profession!.category!.trim(),
        ),
      if (company.formattedSalary != null)
        _DetailRowData(
          icon: Icons.payments_outlined,
          iconColor: AppColors.successGreen,
          bgColor: AppColors.successBg,
          label: s.companySalaryLabel,
          value: company.formattedSalary!,
        ),
      if (company.age != null && company.age!.trim().isNotEmpty)
        _DetailRowData(
          icon: Icons.person_outline_rounded,
          iconColor: AppColors.warningAmber,
          bgColor: AppColors.warningBg,
          label: s.companyRequiredAgeLabel,
          value: _formatAge(context, company.age!.trim()),
        ),
      if (company.industry != null && company.industry!.trim().isNotEmpty)
        _DetailRowData(
          icon: Icons.domain_outlined,
          iconColor: AppColors.darkNavy,
          bgColor: AppColors.softBlueBg,
          label: s.companyIndustryLabel,
          value: company.industry!.trim(),
        ),
    ];

    if (rows.isEmpty) return const SizedBox.shrink();

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.whiteColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.borderGrey),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            s.companyOpportunityDetailsTitle,
            style: getTextStyle().darkNavy.w700.s16,
          ),
          14.szH,
          for (var i = 0; i < rows.length; i++) ...[
            if (i > 0) ...[
              12.szH,
              const Divider(color: AppColors.dividerGrey, height: 1),
              12.szH,
            ],
            ProfileDetailRow(
              icon: rows[i].icon,
              iconColor: rows[i].iconColor,
              bgColor: rows[i].bgColor,
              label: rows[i].label,
              value: rows[i].value,
            ),
          ],
        ],
      ),
    );
  }

  String _formatAge(BuildContext context, String rawAge) {
    final isNumeric = RegExp(r'^\d+$').hasMatch(rawAge);
    return isNumeric ? '$rawAge ${S.of(context).yearsOld}' : rawAge;
  }
}

class _DetailRowData {
  final IconData icon;
  final Color iconColor;
  final Color bgColor;
  final String label;
  final String value;

  const _DetailRowData({
    required this.icon,
    required this.iconColor,
    required this.bgColor,
    required this.label,
    required this.value,
  });
}
