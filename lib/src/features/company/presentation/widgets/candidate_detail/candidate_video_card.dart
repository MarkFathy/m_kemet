import 'dart:async';

import 'package:m_kemet/generated/l10n.dart';
import 'package:m_kemet/src/config/res/color_manager.dart';
import 'package:m_kemet/src/config/res/font_manager.dart';
import 'package:m_kemet/src/config/res/text_style_extensions.dart';
import 'package:m_kemet/src/core/extensions/sized_box_helper.dart';
import 'package:m_kemet/src/core/widgets/image_widgets/video_thumbnail_preview.dart';
import 'package:m_kemet/src/core/widgets/video_preview_modal.dart';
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
              color: AppColors.whiteColor,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.borderGrey),
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: AppColors.softBlueBg,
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
                        style: getTextStyle().darkNavy.w600.s16,
                      ),
                      3.szH,
                      Text(
                        S.of(context).noCandidateVideo,
                        style: getTextStyle().greyColor.w400.s13,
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
          style: getTextStyle().darkNavy.w600.s16,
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
                                color: AppColors.darkNavy.withValues(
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
                                    style: getTextStyle().whiteColor.w600.s12,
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
