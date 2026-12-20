import 'package:m_kemet/generated/l10n.dart';
import 'package:m_kemet/src/core/extensions/context_extension.dart';
import 'package:m_kemet/src/core/widgets/display/info_chip.dart';
import 'package:m_kemet/src/features/company/domain/entities/candidate_entity.dart';
import 'package:material_ui/material_ui.dart';

class CandidateCardInfoChips extends StatelessWidget {
  final CandidateEntity candidate;

  const CandidateCardInfoChips({super.key, required this.candidate});

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        if (candidate.currentCountry.isNotEmpty)
          InfoChip(
            icon: Icons.location_on_outlined,
            label:
                '${s.currentLocation}: ${candidate.currentCountryFlag.isNotEmpty ? "${candidate.currentCountryFlag} " : ""}${candidate.currentCountry}',
            bgColor: context.colors.surfaceContainerLow,
            textColor: context.colors.primary,
          ),
        if (candidate.targetCountries.isNotEmpty)
          InfoChip(
            icon: Icons.flight_takeoff_rounded,
            label: '${s.requestedDestination}: ${candidate.targetCountries}',
            bgColor: context.colors.secondaryContainer,
            textColor: context.colors.primary,
          ),
        InfoChip(
          icon: Icons.badge_outlined,
          label: candidate.passportStatusLabel.isNotEmpty
              ? candidate.passportStatusLabel
              : (candidate.isValidPassport
                    ? s.validPassport
                    : s.invalidPassport),
          bgColor: candidate.isValidPassport
              ? context.statusColors.successContainer
              : context.colors.errorContainer,
          textColor: candidate.isValidPassport
              ? context.statusColors.success
              : context.colors.error,
        ),
      ],
    );
  }
}
