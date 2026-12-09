import 'dart:async';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:m_kemet/src/config/res/color_manager.dart';
import 'package:m_kemet/src/config/res/font_manager.dart';
import 'package:m_kemet/src/config/res/text_style_extensions.dart';
import 'package:m_kemet/src/core/extensions/sized_box_helper.dart';
import 'package:m_kemet/src/core/widgets/image_widgets/full_screen_image_viewer.dart';
import 'package:m_kemet/src/features/company/domain/entities/candidate_entity.dart';
import 'package:material_ui/material_ui.dart';

class CandidateCardHeader extends StatelessWidget {
  final CandidateEntity candidate;
  final VoidCallback onToggleSave;

  const CandidateCardHeader({
    super.key,
    required this.candidate,
    required this.onToggleSave,
  });

  String _experienceText(BuildContext context) {
    final raw = candidate.experienceYears.trim();
    final isNumeric = RegExp(r'^\d+([.,]\d+)?$').hasMatch(raw);
    return isNumeric ? '$raw ${S.of(context).yearsOld}' : raw;
  }

  @override
  Widget build(BuildContext context) => Row(
    children: [
      GestureDetector(
        onTap: candidate.photoUrl.isNotEmpty
            ? () => unawaited(
                FullScreenImageViewer.show(
                  context,
                  imageUrl: candidate.photoUrl,
                ),
              )
            : null,
        child: ClipOval(
          child: Container(
            width: 52,
            height: 52,
            color: AppColors.softBlueBg,
            child: candidate.photoUrl.isNotEmpty
                ? CachedNetworkImage(
                    imageUrl: candidate.photoUrl,
                    width: 52,
                    height: 52,
                    memCacheWidth: 156,
                    memCacheHeight: 156,
                    maxWidthDiskCache: 156,
                    maxHeightDiskCache: 156,
                    fit: BoxFit.cover,
                    placeholder: (context, url) => const Center(
                      child: Icon(
                        Icons.person_rounded,
                        size: 28,
                        color: AppColors.darkNavy,
                      ),
                    ),
                    errorWidget: (context, url, error) => const Center(
                      child: Icon(
                        Icons.person_rounded,
                        size: 28,
                        color: AppColors.darkNavy,
                      ),
                    ),
                  )
                : const Center(
                    child: Icon(
                      Icons.person_rounded,
                      size: 28,
                      color: AppColors.darkNavy,
                    ),
                  ),
          ),
        ),
      ),
      12.szW,
      Expanded(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  flex: 2,
                  child: Text(
                    candidate.name,
                    style: getTextStyle().darkNavy.w600.s16,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                6.szW,
                if (candidate.isVerified)
                  Flexible(
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 6,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.successBg,
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(
                            Icons.verified_rounded,
                            size: 12,
                            color: AppColors.successGreen,
                          ),
                          2.szW,
                          Flexible(
                            child: Text(
                              candidate.verificationBadge.isNotEmpty
                                  ? candidate.verificationBadge
                                  : S.of(context).verifiedBadge,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: getTextStyle().w600.s11.copyWith(
                                color: AppColors.successGreen,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
            4.szH,
            Text(
              candidate.profession,
              style: getTextStyle().steelBlue.w600.s13,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            if (candidate.experienceYears.isNotEmpty &&
                candidate.experienceYears != '0') ...[
              4.szH,
              Text(
                '${S.of(context).experienceLabel}: ${_experienceText(context)}',
                style: getTextStyle().greyColor.w400.s12,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ],
        ),
      ),
      IconButton(
        onPressed: onToggleSave,
        padding: EdgeInsets.zero,
        constraints: const BoxConstraints(minWidth: 40, minHeight: 40),
        icon: Icon(
          candidate.isSaved
              ? Icons.bookmark_rounded
              : Icons.bookmark_border_rounded,
          color: candidate.isSaved
              ? AppColors.warningAmber
              : AppColors.greyColor,
          size: 22,
        ),
      ),
    ],
  );
}
