import 'package:m_kemet/core/extensions/context_extension.dart';
import 'package:m_kemet/core/extensions/sized_box_helper.dart';
import 'package:m_kemet/core/widgets/display/profile_detail_row.dart';
import 'package:m_kemet/features/job_seeker/domain/entities/companies/company_listing_entity.dart';
import 'package:m_kemet/features/job_seeker/presentation/shared/company_display_mapper.dart';
import 'package:m_kemet/generated/l10n.dart';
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
          iconColor: context.colors.primary,
          bgColor: context.colors.secondaryContainer,
          label: s.companyProfessionLabel,
          value: company.profession!.name.trim(),
        ),
      if (company.profession?.category != null &&
          company.profession!.category!.trim().isNotEmpty)
        _DetailRowData(
          icon: Icons.category_outlined,
          iconColor: context.colors.secondary,
          bgColor: context.colors.surfaceContainerLow,
          label: s.companyCategoryLabel,
          value: company.profession!.category!.trim(),
        ),
      if (company.displayFormattedSalary != null)
        _DetailRowData(
          icon: Icons.payments_outlined,
          iconColor: context.statusColors.success,
          bgColor: context.statusColors.successContainer,
          label: s.companySalaryLabel,
          value: company.displayFormattedSalary!,
        ),
      if (company.age != null && company.age!.trim().isNotEmpty)
        _DetailRowData(
          icon: Icons.person_outline_rounded,
          iconColor: context.statusColors.warning,
          bgColor: context.statusColors.warningContainer,
          label: s.companyRequiredAgeLabel,
          value: _formatAge(context, company.age!.trim()),
        ),
      if (company.industry != null && company.industry!.trim().isNotEmpty)
        _DetailRowData(
          icon: Icons.domain_outlined,
          iconColor: context.colors.primary,
          bgColor: context.colors.secondaryContainer,
          label: s.companyIndustryLabel,
          value: company.industry!.trim(),
        ),
    ];

    if (rows.isEmpty) return const SizedBox.shrink();

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: context.colors.onPrimary,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: context.colors.outline),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            s.companyOpportunityDetailsTitle,
            style: context.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
          ),
          14.szH,
          for (var i = 0; i < rows.length; i++) ...[
            if (i > 0) ...[
              12.szH,
              const Divider(height: 1),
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
