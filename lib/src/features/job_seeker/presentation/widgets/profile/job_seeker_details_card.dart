import 'package:m_kemet/generated/l10n.dart';
import 'package:m_kemet/src/core/extensions/context_extension.dart';
import 'package:m_kemet/src/core/extensions/sized_box_helper.dart';
import 'package:m_kemet/src/core/theme/color_manager.dart';
import 'package:m_kemet/src/core/widgets/display/profile_detail_row.dart';
import 'package:material_ui/material_ui.dart';

class JobSeekerDetailsCard extends StatelessWidget {
  final String name;
  final String phone;
  final String email;
  final String countryDisplay;
  final String gender;

  const JobSeekerDetailsCard({
    super.key,
    required this.name,
    required this.phone,
    required this.email,
    required this.countryDisplay,
    required this.gender,
  });

  static const Color _lightBlueBg = AppColors.softBlueBg;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
    decoration: BoxDecoration(
      color: context.colors.onPrimary,
      borderRadius: BorderRadius.circular(12),
      border: Border.all(color: context.colors.outline),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: _lightBlueBg,
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(
                Icons.badge_outlined,
                color: AppColors.darkNavy,
                size: 16,
              ),
            ),
            8.szW,
            Expanded(
              child: Text(
                S.of(context).accountAndProfileDetailsTitle,
                style: context.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
              ),
            ),
          ],
        ),
        14.szH,
        ProfileDetailRow(
          icon: Icons.person_outline_rounded,
          iconColor: context.colors.primary,
          bgColor: _lightBlueBg,
          label: S.of(context).fullNameLabel,
          value: name.isNotEmpty ? name : '—',
        ),
        12.szH,
        const Divider(color: AppColors.dividerGrey, height: 1),
        12.szH,
        ProfileDetailRow(
          icon: Icons.phone_outlined,
          iconColor: context.colors.primary,
          bgColor: _lightBlueBg,
          label: S.of(context).phoneLabel,
          value: phone.isNotEmpty ? phone : '—',
        ),
        /*
          12.szH,
          const Divider(color: AppColors.dividerGrey, height: 1),
          12.szH,
          ProfileDetailRow(
            icon: Icons.email_outlined,
            iconColor: context.colors.primary,
            bgColor: _lightBlueBg,
            label: S.of(context).emailLabel,
            value: email.isNotEmpty ? email : '—',
          ),
          */
        if (countryDisplay.isNotEmpty) ...[
          12.szH,
          const Divider(color: AppColors.dividerGrey, height: 1),
          12.szH,
          ProfileDetailRow(
            icon: Icons.public_rounded,
            iconColor: context.colors.primary,
            bgColor: _lightBlueBg,
            label: S.of(context).currentCountryLabel,
            value: countryDisplay,
          ),
        ],
        if (gender.isNotEmpty) ...[
          12.szH,
          const Divider(color: AppColors.dividerGrey, height: 1),
          12.szH,
          ProfileDetailRow(
            icon: Icons.wc_rounded,
            iconColor: context.colors.primary,
            bgColor: _lightBlueBg,
            label: S.of(context).genderLabel,
            value: gender,
          ),
        ],
      ],
    ),
  );
}
