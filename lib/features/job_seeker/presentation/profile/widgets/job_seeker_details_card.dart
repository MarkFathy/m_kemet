import 'package:m_kemet/core/extensions/context_extension.dart';
import 'package:m_kemet/core/extensions/sized_box_helper.dart';
import 'package:m_kemet/core/widgets/display/profile_detail_row.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:material_ui/material_ui.dart';

class JobSeekerDetailsCard extends StatelessWidget {
  final String name;
  final String phone;
  final String email;
  final String countryDisplay;
  final String gender;

  const JobSeekerDetailsCard({
    required this.name,
    required this.phone,
    required this.email,
    required this.countryDisplay,
    required this.gender,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final iconBg = context.colors.secondaryContainer;
    final iconColor = context.colors.primary;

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
          Row(
            spacing: 8,
            children: [
              Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: iconBg,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(
                  Icons.badge_outlined,
                  color: iconColor,
                  size: 16,
                ),
              ),
              Expanded(
                child: Text(
                  s.accountAndProfileDetailsTitle,
                  style: context.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          14.szH,
          ProfileDetailRow(
            icon: Icons.person_outline_rounded,
            iconColor: iconColor,
            bgColor: iconBg,
            label: s.fullNameLabel,
            value: name.isNotEmpty ? name : '—',
          ),
          12.szH,
          const Divider(height: 1),
          12.szH,
          ProfileDetailRow(
            icon: Icons.phone_outlined,
            iconColor: iconColor,
            bgColor: iconBg,
            label: s.phoneLabel,
            value: phone.isNotEmpty ? phone : '—',
          ),
          if (countryDisplay.isNotEmpty) ...[
            12.szH,
            const Divider(height: 1),
            12.szH,
            ProfileDetailRow(
              icon: Icons.public_rounded,
              iconColor: iconColor,
              bgColor: iconBg,
              label: s.currentCountryLabel,
              value: countryDisplay,
            ),
          ],
          if (gender.isNotEmpty) ...[
            12.szH,
            const Divider(height: 1),
            12.szH,
            ProfileDetailRow(
              icon: Icons.wc_rounded,
              iconColor: iconColor,
              bgColor: iconBg,
              label: s.genderLabel,
              value: gender,
            ),
          ],
        ],
      ),
    );
  }
}
