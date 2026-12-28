import 'package:m_kemet/core/extensions/context_extension.dart';
import 'package:m_kemet/core/extensions/sized_box_helper.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:material_ui/material_ui.dart';

class CompanyProfileHeaderCard extends StatelessWidget {
  final String companyName;
  final bool isVerified;
  final String? status;

  const CompanyProfileHeaderCard({
    super.key,
    required this.companyName,
    this.isVerified = false,
    this.status,
  });

  @override
  Widget build(BuildContext context) {
    final subtitleText = status == 'active'
        ? S.of(context).corporateAccountActive
        : (isVerified
              ? S.of(context).corporateAccountVerified
              : S.of(context).corporateAccount);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      decoration: BoxDecoration(
        color: context.colors.onPrimary,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: context.colors.outline),
      ),
      child: Row(
        spacing: 14,
        children: [
          CircleAvatar(
            radius: 28,
            backgroundColor: context.colors.secondaryContainer,
            child: Icon(
              Icons.business_rounded,
              color: context.colors.primary,
              size: 26,
            ),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 4,
              children: [
                Row(
                  children: [
                    Flexible(
                      child: Text(
                        companyName.isNotEmpty
                            ? companyName
                            : S.of(context).companyAccount,
                        style: context.textTheme.titleMedium,
                      ),
                    ),
                    if (isVerified || status == 'active') ...[
                      6.szW,
                      Icon(
                        Icons.verified_rounded,
                        size: 16,
                        color: context.statusColors.success,
                      ),
                    ],
                  ],
                ),
                Text(
                  subtitleText,
                  style: context.textTheme.labelLarge?.copyWith(
                    color: context.colors.onSurfaceVariant,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
