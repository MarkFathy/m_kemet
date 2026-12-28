import 'package:m_kemet/core/extensions/context_extension.dart';
import 'package:m_kemet/core/extensions/sized_box_helper.dart';
import 'package:m_kemet/features/company/presentation/shared/company_display_mapper.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:m_kemet/shared/domain/entities/candidate_entity.dart';
import 'package:material_ui/material_ui.dart';

class CandidateQualificationsCard extends StatelessWidget {
  final CandidateEntity candidate;

  const CandidateQualificationsCard({super.key, required this.candidate});

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final rows = <MapEntry<String, String>>[
      if (candidate.currentCountry.isNotEmpty)
        MapEntry(
          s.currentLocation,
          candidate.currentCountryFlag.isNotEmpty
              ? '${candidate.currentCountryFlag} ${candidate.currentCountry}'
              : candidate.currentCountry,
        ),
      if (candidate.targetCountries.isNotEmpty)
        MapEntry(s.requestedDestination, candidate.targetCountries),
      if (candidate.passportStatusLabel.isNotEmpty || candidate.isValidPassport)
        MapEntry(
          s.passportStatusLabel,
          candidate.passportStatusLabel.isNotEmpty
              ? candidate.passportStatusLabel
              : (candidate.isValidPassport
                    ? s.validPassport
                    : s.invalidPassport),
        ),
      if (candidate.gender.isNotEmpty)
        MapEntry(s.genderLabel, candidate.localizedGender(context)),
      if (candidate.age > 0)
        MapEntry(s.ageLabel, '${candidate.age} ${s.yearsOld}'),
      if (candidate.expectedSalary.isNotEmpty)
        MapEntry(s.expectedSalaryLabel, candidate.expectedSalary),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (candidate.bio.isNotEmpty) ...[
          Text(s.candidateBioTitle, style: context.textTheme.titleMedium),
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
        if (rows.isNotEmpty) ...[
          Text(s.candidateDetailsTitle, style: context.textTheme.titleMedium),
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
                return _QualificationDetailRow(
                  title: row.key,
                  value: row.value,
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

class _QualificationDetailRow extends StatelessWidget {
  final String title;
  final String value;
  final bool isLast;

  const _QualificationDetailRow({
    required this.title,
    required this.value,
    required this.isLast,
  });

  @override
  Widget build(BuildContext context) => Column(
    children: [
      Padding(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 12,
          children: [
            Flexible(
              flex: 2,
              child: Text(
                title,
                style: context.textTheme.labelLarge?.copyWith(
                  color: context.colors.onSurfaceVariant,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ),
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
      if (!isLast) Divider(height: 1, color: context.colors.outlineVariant),
    ],
  );
}
