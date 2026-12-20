import 'package:m_kemet/generated/l10n.dart';
import 'package:m_kemet/src/core/extensions/context_extension.dart';
import 'package:m_kemet/src/core/extensions/sized_box_helper.dart';
import 'package:m_kemet/src/core/theme/color_manager.dart';
import 'package:m_kemet/src/core/widgets/display/profile_detail_row.dart';
import 'package:material_ui/material_ui.dart';

class CompanyProfileDetailsCard extends StatelessWidget {
  final String companyName;
  final String phone;
  final String email;
  final String? crNumber;
  final String? location;

  const CompanyProfileDetailsCard({
    super.key,
    required this.companyName,
    required this.phone,
    required this.email,
    this.crNumber,
    this.location,
  });

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
    decoration: BoxDecoration(
      color: context.colors.onPrimary,
      borderRadius: BorderRadius.circular(12),
      border: Border.all(color: context.colors.outline),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          S.of(context).companyInfoTitle,
          style: context.textTheme.titleMedium,
        ),
        if (companyName.trim().isNotEmpty) ...[
          14.szH,
          ProfileDetailRow(
            icon: Icons.business_outlined,
            iconColor: context.colors.primary,
            bgColor: context.colors.secondaryContainer,
            label: S.of(context).companyNameField,
            value: companyName,
          ),
        ],
        if (phone.trim().isNotEmpty) ...[
          12.szH,
          const Divider(color: AppColors.dividerGrey, height: 1),
          12.szH,
          ProfileDetailRow(
            icon: Icons.phone_outlined,
            iconColor: context.statusColors.success,
            bgColor: context.statusColors.successContainer,
            label: S.of(context).companyPhoneField,
            value: phone,
          ),
        ],
        /*
          if (email.trim().isNotEmpty) ...[
            12.szH,
            const Divider(color: AppColors.dividerGrey, height: 1),
            12.szH,
            ProfileDetailRow(
              icon: Icons.email_outlined,
              iconColor: context.statusColors.warning,
              bgColor: context.statusColors.warningContainer,
              label: S.of(context).companyEmailField,
              value: email,
            ),
          ],
          */
        if (crNumber != null && crNumber!.trim().isNotEmpty) ...[
          12.szH,
          const Divider(color: AppColors.dividerGrey, height: 1),
          12.szH,
          ProfileDetailRow(
            icon: Icons.badge_outlined,
            iconColor: context.colors.primary,
            bgColor: context.colors.surfaceContainerLow,
            label: S.of(context).companyCrField,
            value: crNumber!,
          ),
        ],
        if (location != null && location!.trim().isNotEmpty) ...[
          12.szH,
          const Divider(color: AppColors.dividerGrey, height: 1),
          12.szH,
          ProfileDetailRow(
            icon: Icons.location_on_outlined,
            iconColor: context.colors.secondary,
            bgColor: context.colors.secondaryContainer,
            label: S.of(context).companyLocationField,
            value: location!,
          ),
        ],
      ],
    ),
  );
}
