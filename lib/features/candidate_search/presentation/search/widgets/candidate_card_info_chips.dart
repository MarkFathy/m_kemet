import 'package:m_kemet/core/extensions/context_extension.dart';
import 'package:m_kemet/core/widgets/display/info_chip.dart';
import 'package:m_kemet/features/candidate_search/presentation/shared/candidate_display_mapper.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:m_kemet/shared/domain/entities/candidate_entity.dart';
import 'package:material_ui/material_ui.dart';

class CandidateCardInfoChips extends StatelessWidget {
  final CandidateEntity candidate;

  const CandidateCardInfoChips({required this.candidate, super.key});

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
            label: candidate.currentLocationLabel(s),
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
          label: candidate.passportLabel(s),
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
