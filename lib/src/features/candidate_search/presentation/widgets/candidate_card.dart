import 'package:m_kemet/generated/l10n.dart';
import 'package:m_kemet/src/core/extensions/context_extension.dart';
import 'package:m_kemet/src/core/theme/color_manager.dart';
import 'package:m_kemet/src/features/candidate_search/presentation/widgets/candidate_card_header.dart';
import 'package:m_kemet/src/features/candidate_search/presentation/widgets/candidate_card_info_chips.dart';
import 'package:m_kemet/src/features/company/domain/entities/candidate_entity.dart';
import 'package:material_ui/material_ui.dart';

class CandidateCard extends StatelessWidget {
  final CandidateEntity candidate;
  final VoidCallback onViewProfile;
  final VoidCallback onToggleSave;

  const CandidateCard({
    super.key,
    required this.candidate,
    required this.onViewProfile,
    required this.onToggleSave,
  });

  static const BorderRadius _cardRadius = BorderRadius.all(Radius.circular(12));
  static const RoundedRectangleBorder _cardShape = RoundedRectangleBorder(
    borderRadius: _cardRadius,
    side: BorderSide(color: AppColors.borderGrey),
  );

  @override
  Widget build(BuildContext context) => Material(
    color: context.colors.onPrimary,
    shape: _cardShape,
    child: InkWell(
      onTap: onViewProfile,
      borderRadius: _cardRadius,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CandidateCardHeader(
              candidate: candidate,
              onToggleSave: onToggleSave,
            ),
            const SizedBox(height: 14),
            const Divider(height: 1, color: AppColors.dividerGrey),
            const SizedBox(height: 12),
            CandidateCardInfoChips(candidate: candidate),
            const SizedBox(height: 14),
            // Footer affordance — the whole card owns the tap.
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Flexible(
                  child: Text(
                    S.of(context).viewCandidateProfile,
                    overflow: TextOverflow.ellipsis,
                    style: context.textTheme.labelLarge,
                  ),
                ),
                const SizedBox(width: 6),
                const Icon(
                  Icons.arrow_forward_rounded,
                  size: 16,
                  color: AppColors.darkNavy,
                ),
              ],
            ),
          ],
        ),
      ),
    ),
  );
}
