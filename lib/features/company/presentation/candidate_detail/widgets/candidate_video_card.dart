import 'dart:async';

import 'package:m_kemet/core/extensions/context_extension.dart';
import 'package:m_kemet/core/extensions/sized_box_helper.dart';
import 'package:m_kemet/core/widgets/media/video_preview_modal.dart';
import 'package:m_kemet/core/widgets/media/video_thumbnail_preview.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:material_ui/material_ui.dart';

class CandidateVideoCard extends StatelessWidget {
  final String videoUrl;
  final String? thumbnailUrl;

  const CandidateVideoCard({
    super.key,
    required this.videoUrl,
    this.thumbnailUrl,
  });

  @override
  Widget build(BuildContext context) {
    if (videoUrl.isEmpty) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            decoration: BoxDecoration(
              color: context.colors.onPrimary,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: context.colors.outline),
            ),
            child: Row(
              spacing: 12,
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: context.colors.secondaryContainer,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(
                    Icons.videocam_off_outlined,
                    color: context.colors.onSurfaceVariant,
                    size: 22,
                  ),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: 3,
                    children: [
                      Text(
                        S.of(context).candidateVideoTitle,
                        style: context.textTheme.titleMedium,
                      ),
                      Text(
                        S.of(context).noCandidateVideo,
                        style: context.textTheme.labelLarge?.copyWith(
                          color: context.colors.onSurfaceVariant,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          20.szH,
        ],
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          S.of(context).candidateVideoTitle,
          style: context.textTheme.titleMedium,
        ),
        10.szH,
        Material(
          type: MaterialType.transparency,
          child: InkWell(
            onTap: () {
              unawaited(
                VideoPreviewModal.show(
                  context,
                  videoUrl: videoUrl,
                  title: S.of(context).candidateVideoTitle,
                ),
              );
            },
            borderRadius: BorderRadius.circular(12),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxHeight: 220),
                child: AspectRatio(
                  aspectRatio: 16 / 9,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      VideoThumbnailPreview(
                        thumbnailUrl: thumbnailUrl,
                      ),
                      Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          spacing: 10,
                          children: [
                            Container(
                              padding: const EdgeInsets.all(14),
                              decoration: BoxDecoration(
                                color: context.colors.primary.withValues(
                                  alpha: 0.9,
                                ),
                                shape: BoxShape.circle,
                              ),
                              child: Icon(
                                Icons.play_arrow_rounded,
                                color: context.colors.onPrimary,
                                size: 34,
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 5,
                              ),
                              decoration: BoxDecoration(
                                color: context.colors.scrim.withValues(
                                  alpha: 0.6,
                                ),
                                borderRadius: BorderRadius.circular(999),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                spacing: 6,
                                children: [
                                  Icon(
                                    Icons.visibility_rounded,
                                    size: 14,
                                    color: context.colors.onPrimary,
                                  ),
                                  Text(
                                    S.of(context).tapToWatchVideo,
                                    style: context.textTheme.labelMedium
                                        ?.copyWith(
                                          color: context.colors.onPrimary,
                                        ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
        20.szH,
      ],
    );
  }
}
