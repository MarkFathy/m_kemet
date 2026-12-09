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

class CandidateDetailSummaryCard extends StatelessWidget {
  final CandidateEntity candidate;

  const CandidateDetailSummaryCard({super.key, required this.candidate});

  String _experienceText(BuildContext context) {
    final raw = candidate.experienceYears.trim();
    final isNumeric = RegExp(r'^\d+([.,]\d+)?$').hasMatch(raw);
    return isNumeric ? '$raw ${S.of(context).yearsOld}' : raw;
  }

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
    decoration: BoxDecoration(
      color: AppColors.whiteColor,
      borderRadius: BorderRadius.circular(12),
      border: Border.all(color: AppColors.borderGrey),
    ),
    child: Row(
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
              width: 72,
              height: 72,
              color: AppColors.softBlueBg,
              child: candidate.photoUrl.isNotEmpty
                  ? CachedNetworkImage(
                      imageUrl: candidate.photoUrl,
                      fit: BoxFit.cover,
                      placeholder: (context, url) => const Center(
                        child: Icon(
                          Icons.person_rounded,
                          size: 36,
                          color: AppColors.darkNavy,
                        ),
                      ),
                      errorWidget: (context, url, error) => const Center(
                        child: Icon(
                          Icons.person_rounded,
                          size: 36,
                          color: AppColors.darkNavy,
                        ),
                      ),
                    )
                  : const Center(
                      child: Icon(
                        Icons.person_rounded,
                        size: 36,
                        color: AppColors.darkNavy,
                      ),
                    ),
            ),
          ),
        ),
        16.szW,
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Flexible(
                    child: Text(
                      candidate.name,
                      style: getTextStyle().darkNavy.w600.s18,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  if (candidate.isVerified) ...[
                    6.szW,
                    const Icon(
                      Icons.verified_rounded,
                      size: 16,
                      color: AppColors.successGreen,
                    ),
                  ],
                ],
              ),
              4.szH,
              Text(
                candidate.profession,
                style: getTextStyle().steelBlue.w600.s13,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              if (candidate.experienceYears.isNotEmpty) ...[
                6.szH,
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
      ],
    ),
  );
}
