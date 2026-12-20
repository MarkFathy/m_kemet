import 'package:m_kemet/generated/l10n.dart';
import 'package:m_kemet/src/core/extensions/context_extension.dart';
import 'package:m_kemet/src/core/extensions/sized_box_helper.dart';
import 'package:m_kemet/src/core/theme/color_manager.dart';
import 'package:m_kemet/src/features/company/domain/entities/candidate_entity.dart';
import 'package:material_ui/material_ui.dart';

class CandidateQualificationsCard extends StatelessWidget {
  final CandidateEntity candidate;

  const CandidateQualificationsCard({super.key, required this.candidate});

  Widget _buildDetailRow(
    BuildContext context,
    String title,
    String value, {
    bool isLast = false,
  }) =>
      Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Flexible(
                  flex: 2,
                  child: Text(title, style: context.textTheme.labelLarge?.copyWith(color: context.colors.onSurfaceVariant, fontWeight: FontWeight.w400)),
                ),
                12.szW,
                Expanded(
                  flex: 3,
                  child: Text(
                    value,
                    textAlign: TextAlign.end,
                    style: context.textTheme.labelLarge,
                  ),
                ),
              ],
            ),
          ),
          if (!isLast) const Divider(height: 1, color: AppColors.dividerGrey),
        ],
      );

  @override
  Widget build(BuildContext context) {
    final rows = <MapEntry<String, String>>[
      if (candidate.currentCountry.isNotEmpty)
        MapEntry(
          S.of(context).currentLocation,
          candidate.currentCountryFlag.isNotEmpty
              ? '${candidate.currentCountryFlag} ${candidate.currentCountry}'
              : candidate.currentCountry,
        ),
      if (candidate.targetCountries.isNotEmpty)
        MapEntry(S.of(context).requestedDestination, candidate.targetCountries),
      if (candidate.passportStatusLabel.isNotEmpty || candidate.isValidPassport)
        MapEntry(
          S.of(context).passportStatusLabel,
          candidate.passportStatusLabel.isNotEmpty
              ? candidate.passportStatusLabel
              : (candidate.isValidPassport
                    ? S.of(context).validPassport
                    : S.of(context).invalidPassport),
        ),
      if (candidate.gender.isNotEmpty)
        MapEntry(
          S.of(context).genderLabel,
          (candidate.gender == 'ذكر' || candidate.gender == 'male')
              ? S.of(context).male
              : ((candidate.gender == 'أنثى' || candidate.gender == 'female')
                    ? S.of(context).female
                    : candidate.gender),
        ),
      if (candidate.age > 0)
        MapEntry(
          S.of(context).ageLabel,
          '${candidate.age} ${S.of(context).yearsOld}',
        ),
      if (candidate.expectedSalary.isNotEmpty)
        MapEntry(S.of(context).expectedSalaryLabel, candidate.expectedSalary),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Bio Section Card
        if (candidate.bio.isNotEmpty) ...[
          Text(
            S.of(context).candidateBioTitle,
            style: context.textTheme.titleMedium,
          ),
          10.szH,
          Container(
            padding: const EdgeInsets.all(16),
            width: double.infinity,
            decoration: BoxDecoration(
              color: context.colors.onPrimary,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: context.colors.outline),
            ),
            child: Text(
              candidate.bio,
              style: context.textTheme.bodyMedium?.copyWith(height: 1.6),
            ),
          ),
          20.szH,
        ],

        // Detailed Qualifications Table
        if (rows.isNotEmpty) ...[
          Text(
            S.of(context).candidateDetailsTitle,
            style: context.textTheme.titleMedium,
          ),
          10.szH,
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: context.colors.onPrimary,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: context.colors.outline),
            ),
            child: Column(
              children: List.generate(rows.length, (index) {
                final row = rows[index];
                return _buildDetailRow(
                  context,
                  row.key,
                  row.value,
                  isLast: index == rows.length - 1,
                );
              }),
            ),
          ),
        ],
      ],
    );
  }
}
