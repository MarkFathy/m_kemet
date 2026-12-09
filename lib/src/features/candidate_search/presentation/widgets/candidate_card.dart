import 'package:m_kemet/generated/l10n.dart';
import 'package:m_kemet/src/config/res/color_manager.dart';
import 'package:m_kemet/src/config/res/font_manager.dart';
import 'package:m_kemet/src/config/res/text_style_extensions.dart';
import 'package:m_kemet/src/core/extensions/sized_box_helper.dart';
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

  @override
  Widget build(BuildContext context) => Material(
    color: AppColors.whiteColor,
    clipBehavior: Clip.antiAlias,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(12),
      side: const BorderSide(color: AppColors.borderGrey),
    ),
    child: InkWell(
      onTap: onViewProfile,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CandidateCardHeader(
              candidate: candidate,
              onToggleSave: onToggleSave,
            ),
            14.szH,
            const Divider(height: 1, color: AppColors.dividerGrey),
            12.szH,
            CandidateCardInfoChips(candidate: candidate),
            14.szH,
            // Footer affordance — the whole card owns the tap.
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Flexible(
                  child: Text(
                    S.of(context).viewCandidateProfile,
                    overflow: TextOverflow.ellipsis,
                    style: getTextStyle().darkNavy.w600.s13,
                  ),
                ),
                6.szW,
                Transform.flip(
                  flipX: Directionality.of(context) == TextDirection.rtl,
                  child: const Icon(
                    Icons.arrow_forward_rounded,
                    size: 16,
                    color: AppColors.darkNavy,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    ),
  );
}
