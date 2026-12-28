import 'package:m_kemet/core/extensions/context_extension.dart';
import 'package:m_kemet/core/theme/app_sizes.dart';
import 'package:m_kemet/features/candidate_search/presentation/search/widgets/candidate_card_header.dart';
import 'package:m_kemet/features/candidate_search/presentation/search/widgets/candidate_card_info_chips.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:m_kemet/shared/domain/entities/candidate_entity.dart';
import 'package:material_ui/material_ui.dart';

class CandidateCard extends StatelessWidget {
  final CandidateEntity candidate;
  final VoidCallback onViewProfile;
  final VoidCallback onToggleSave;

  const CandidateCard({
    required this.candidate,
    required this.onViewProfile,
    required this.onToggleSave,
    super.key,
  });

  static const BorderRadius _cardRadius = BorderRadius.all(
    Radius.circular(AppCircular.r12),
  );

  @override
  Widget build(BuildContext context) => Material(
    color: context.colors.onPrimary,
    shape: RoundedRectangleBorder(
      borderRadius: _cardRadius,
      side: BorderSide(color: context.colors.outline),
    ),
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
            Divider(height: 1, color: context.colors.outlineVariant),
            const SizedBox(height: 12),
            CandidateCardInfoChips(candidate: candidate),
            const SizedBox(height: 14),
            // Footer affordance — the whole card owns the tap.
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              spacing: 6,
              children: [
                Flexible(
                  child: Text(
                    S.of(context).viewCandidateProfile,
                    overflow: TextOverflow.ellipsis,
                    style: context.textTheme.labelLarge,
                  ),
                ),
                Icon(
                  Icons.arrow_forward_rounded,
                  size: 16,
                  color: context.colors.primary,
                ),
              ],
            ),
          ],
        ),
      ),
    ),
  );
}
