import 'dart:async';

import 'package:m_kemet/generated/l10n.dart';
import 'package:m_kemet/src/core/extensions/context_extension.dart';
import 'package:m_kemet/src/core/extensions/sized_box_helper.dart';
import 'package:m_kemet/src/core/theme/color_manager.dart';
import 'package:m_kemet/src/core/widgets/media/video_preview_modal.dart';
import 'package:m_kemet/src/core/widgets/media/video_thumbnail_preview.dart';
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
    // If candidate has no video, display the clear unavailable status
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
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: context.colors.secondaryContainer,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Icon(
                    Icons.videocam_off_outlined,
                    color: AppColors.greyColor,
                    size: 22,
                  ),
                ),
                12.szW,
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        S.of(context).candidateVideoTitle,
                        style: context.textTheme.titleMedium,
                      ),
                      3.szH,
                      Text(
                        S.of(context).noCandidateVideo,
                        style: context.textTheme.labelLarge?.copyWith(color: context.colors.onSurfaceVariant, fontWeight: FontWeight.w400),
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

    // When candidate HAS video: show clickable video card that plays the video
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          S.of(context).candidateVideoTitle,
          style: context.textTheme.titleMedium,
        ),
        10.szH,
        Material(
          color: Colors.transparent,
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
                      // Video thumbnail: displays video first frame if no thumbnailUrl
                      VideoThumbnailPreview(
                        thumbnailUrl: thumbnailUrl,
                        videoUrl: videoUrl,
                      ),

                      // Play Button & "Click to watch" banner
                      Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              padding: const EdgeInsets.all(14),
                              decoration: BoxDecoration(
                                color: context.colors.primary.withValues(
                                  alpha: 0.9,
                                ),
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(
                                Icons.play_arrow_rounded,
                                color: AppColors.whiteColor,
                                size: 34,
                              ),
                            ),
                            10.szH,
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 5,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.black.withValues(alpha: 0.6),
                                borderRadius: BorderRadius.circular(999),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  const Icon(
                                    Icons.visibility_rounded,
                                    size: 14,
                                    color: AppColors.whiteColor,
                                  ),
                                  6.szW,
                                  Text(
                                    S.of(context).tapToWatchVideo,
                                    style: context.textTheme.labelMedium?.copyWith(color: context.colors.onPrimary),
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
