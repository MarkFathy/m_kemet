import 'package:m_kemet/core/extensions/context_extension.dart';
import 'package:m_kemet/core/extensions/sized_box_helper.dart';
import 'package:m_kemet/core/widgets/display/profile_detail_row.dart';
import 'package:m_kemet/features/job_seeker/domain/entities/companies/company_listing_entity.dart';
import 'package:m_kemet/features/job_seeker/presentation/shared/company_display_mapper.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:material_ui/material_ui.dart';

class CompanyDetailLocationCard extends StatelessWidget {
  final CompanyListingEntity company;

  const CompanyDetailLocationCard({required this.company, super.key});

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final rows = <_LocationRowData>[
      if (company.displayCountry != null)
        _LocationRowData(
          icon: Icons.public_rounded,
          iconColor: context.colors.primary,
          bgColor: context.colors.secondaryContainer,
          label: s.companyCountryLabel,
          value: company.displayCountry!,
        ),
      if (company.city != null && company.city!.trim().isNotEmpty)
        _LocationRowData(
          icon: Icons.location_city_rounded,
          iconColor: context.colors.secondary,
          bgColor: context.colors.surfaceContainerLow,
          label: s.companyCityLabel,
          value: company.city!.trim(),
        ),
      if (company.address != null && company.address!.trim().isNotEmpty)
        _LocationRowData(
          icon: Icons.location_on_outlined,
          iconColor: context.colors.primary,
          bgColor: context.colors.secondaryContainer,
          label: s.companyAddressLabel,
          value: company.address!.trim(),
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
            s.companyLocationDetailsTitle,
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
}

class _LocationRowData {
  final IconData icon;
  final Color iconColor;
  final Color bgColor;
  final String label;
  final String value;

  const _LocationRowData({
    required this.icon,
    required this.iconColor,
    required this.bgColor,
    required this.label,
    required this.value,
  });
}
