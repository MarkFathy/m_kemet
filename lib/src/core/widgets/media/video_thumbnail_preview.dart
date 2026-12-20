import 'package:cached_network_image/cached_network_image.dart';
import 'package:m_kemet/src/core/theme/color_manager.dart';
import 'package:material_ui/material_ui.dart';

class VideoThumbnailPreview extends StatelessWidget {
  final String? thumbnailUrl;
  final String videoUrl;
  final BoxFit fit;

  const VideoThumbnailPreview({
    required this.videoUrl,
    super.key,
    this.thumbnailUrl,
    this.fit = BoxFit.cover,
  });

  @override
  Widget build(BuildContext context) {
    final trimmedThumb = thumbnailUrl?.trim();
    if (trimmedThumb != null && trimmedThumb.isNotEmpty) {
      final dpr = MediaQuery.devicePixelRatioOf(context);
      final maxCacheWidth = (MediaQuery.sizeOf(context).width * dpr)
          .round()
          .clamp(320, 960);
      return CachedNetworkImage(
        imageUrl: trimmedThumb,
        fit: fit,
        memCacheWidth: maxCacheWidth,
        maxWidthDiskCache: maxCacheWidth,
        color: Colors.black.withValues(alpha: 0.35),
        colorBlendMode: BlendMode.darken,
        placeholder: (context, url) => Container(color: AppColors.midnightNavy),
        errorWidget: (context, url, error) => _buildFallback(),
      );
    }

    // Do not eagerly initialize a remote VideoPlayerController just to grab
    // a first-frame thumbnail — that downloads video data before the user taps play.
    return _buildFallback();
  }

  Widget _buildFallback() => DecoratedBox(
    decoration: const BoxDecoration(
      gradient: LinearGradient(
        colors: [AppColors.midnightNavy, AppColors.darkNavy],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
    ),
    child: Center(
      child: Icon(
        Icons.video_library_rounded,
        size: 54,
        color: AppColors.whiteColor.withValues(alpha: 0.12),
      ),
    ),
  );
}
