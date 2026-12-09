import 'package:m_kemet/generated/l10n.dart';
import 'package:m_kemet/src/config/res/color_manager.dart';
import 'package:m_kemet/src/core/widgets/info_chip.dart';
import 'package:m_kemet/src/features/company/domain/entities/candidate_entity.dart';
import 'package:material_ui/material_ui.dart';

class CandidateCardInfoChips extends StatelessWidget {
  final CandidateEntity candidate;

  const CandidateCardInfoChips({super.key, required this.candidate});

  @override
  Widget build(BuildContext context) => Wrap(
    spacing: 8,
    runSpacing: 8,
    children: [
      if (candidate.currentCountry.isNotEmpty)
        InfoChip(
          icon: Icons.location_on_outlined,
          label:
              '${S.of(context).currentLocation}: ${candidate.currentCountryFlag.isNotEmpty ? "${candidate.currentCountryFlag} " : ""}${candidate.currentCountry}',
          bgColor: AppColors.chipBg,
          textColor: AppColors.darkNavy,
        ),
      if (candidate.targetCountries.isNotEmpty)
        InfoChip(
          icon: Icons.flight_takeoff_rounded,
          label:
              '${S.of(context).requestedDestination}: ${candidate.targetCountries}',
          bgColor: AppColors.softBlueBg,
          textColor: AppColors.darkNavy,
        ),
      InfoChip(
        icon: Icons.badge_outlined,
        label: candidate.passportStatusLabel.isNotEmpty
            ? candidate.passportStatusLabel
            : (candidate.isValidPassport
                  ? S.of(context).validPassport
                  : S.of(context).invalidPassport),
        bgColor: candidate.isValidPassport
            ? AppColors.successBg
            : AppColors.errorBg,
        textColor: candidate.isValidPassport
            ? AppColors.successGreen
            : AppColors.errorRed,
      ),
    ],
  );
}
