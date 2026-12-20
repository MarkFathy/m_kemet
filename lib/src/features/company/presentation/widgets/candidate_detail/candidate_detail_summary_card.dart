import 'dart:async';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:m_kemet/src/core/extensions/context_extension.dart';
import 'package:m_kemet/src/core/extensions/sized_box_helper.dart';
import 'package:m_kemet/src/core/theme/color_manager.dart';
import 'package:m_kemet/src/core/widgets/media/full_screen_image_viewer.dart';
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
      color: context.colors.onPrimary,
      borderRadius: BorderRadius.circular(12),
      border: Border.all(color: context.colors.outline),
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
              color: context.colors.secondaryContainer,
              child: candidate.photoUrl.isNotEmpty
                  ? Builder(
                      builder: (context) {
                        final cacheSize =
                            (72 * MediaQuery.devicePixelRatioOf(context))
                                .round()
                                .clamp(72, 320);
                        return CachedNetworkImage(
                          imageUrl: candidate.photoUrl,
                          width: 72,
                          height: 72,
                          memCacheWidth: cacheSize,
                          memCacheHeight: cacheSize,
                          maxWidthDiskCache: cacheSize,
                          maxHeightDiskCache: cacheSize,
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
                        );
                      },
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
                      style: context.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w600, fontSize: 18),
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
                style: context.textTheme.labelLarge?.copyWith(color: context.colors.secondary),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              if (candidate.experienceYears.isNotEmpty) ...[
                6.szH,
                Text(
                  '${S.of(context).experienceLabel}: ${_experienceText(context)}',
                  style: context.textTheme.bodySmall,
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
