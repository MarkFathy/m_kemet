import 'package:m_kemet/generated/l10n.dart';
import 'package:m_kemet/src/config/res/color_manager.dart';
import 'package:m_kemet/src/config/res/font_manager.dart';
import 'package:m_kemet/src/config/res/text_style_extensions.dart';
import 'package:m_kemet/src/core/extensions/sized_box_helper.dart';
import 'package:m_kemet/src/core/widgets/profile_detail_row.dart';
import 'package:m_kemet/src/features/job_seeker/domain/entities/company_listing_entity.dart';
import 'package:material_ui/material_ui.dart';

class CompanyDetailLocationCard extends StatelessWidget {
  final CompanyListingEntity company;

  const CompanyDetailLocationCard({required this.company, super.key});

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final rows = <_LocationRowData>[
      if (company.countryDisplay != null)
        _LocationRowData(
          icon: Icons.public_rounded,
          iconColor: AppColors.darkNavy,
          bgColor: AppColors.softBlueBg,
          label: s.companyCountryLabel,
          value: company.countryDisplay!,
        ),
      if (company.city != null && company.city!.trim().isNotEmpty)
        _LocationRowData(
          icon: Icons.location_city_rounded,
          iconColor: AppColors.steelBlue,
          bgColor: AppColors.chipBg,
          label: s.companyCityLabel,
          value: company.city!.trim(),
        ),
      if (company.address != null && company.address!.trim().isNotEmpty)
        _LocationRowData(
          icon: Icons.location_on_outlined,
          iconColor: AppColors.darkNavy,
          bgColor: AppColors.softBlueBg,
          label: s.companyAddressLabel,
          value: company.address!.trim(),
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
            s.companyLocationDetailsTitle,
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
