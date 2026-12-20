import 'package:m_kemet/generated/l10n.dart';
import 'package:m_kemet/src/core/extensions/context_extension.dart';
import 'package:m_kemet/src/core/theme/color_manager.dart';
import 'package:material_ui/material_ui.dart';
import 'package:video_player/video_player.dart';

String _formatDuration(Duration duration) {
  final minutes = duration.inMinutes.remainder(60).toString().padLeft(2, '0');
  final seconds = duration.inSeconds.remainder(60).toString().padLeft(2, '0');
  return '$minutes:$seconds';
}

class VideoPlayerArea extends StatelessWidget {
  final VideoPlayerController? controller;
  final bool isInitialized;
  final bool hasError;
  final bool showControls;
  final bool isMuted;
  final bool isDragging;
  final double dragPositionMs;
  final String? seekFeedback;
  final VoidCallback onToggleControls;
  final ValueChanged<int> onSeekRelative;
  final VoidCallback onTogglePlayPause;
  final VoidCallback onToggleMute;
  final ValueChanged<double> onScrubStart;
  final ValueChanged<double> onScrubUpdate;
  final ValueChanged<double> onScrubEnd;

  const VideoPlayerArea({
    super.key,
    required this.controller,
    required this.isInitialized,
    required this.hasError,
    required this.showControls,
    required this.isMuted,
    required this.isDragging,
    required this.dragPositionMs,
    required this.seekFeedback,
    required this.onToggleControls,
    required this.onSeekRelative,
    required this.onTogglePlayPause,
    required this.onToggleMute,
    required this.onScrubStart,
    required this.onScrubUpdate,
    required this.onScrubEnd,
  });

  @override
  Widget build(BuildContext context) {
    if (hasError) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.error_outline_rounded,
                color: AppColors.errorRed,
                size: 48,
              ),
              const SizedBox(height: 12),
              Text(
                S.of(context).cannotPlayVideo,
                style: context.textTheme.titleSmall?.copyWith(
                  color: context.colors.onPrimary,
                  fontSize: 15,
                ),
              ),
            ],
          ),
        ),
      );
    }

    if (!isInitialized || controller == null) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const CircularProgressIndicator(color: AppColors.skyBlue),
            const SizedBox(height: 14),
            Text(
              S.of(context).preparingVideoPlayer,
              style: context.textTheme.bodyMedium?.copyWith(
                color: context.colors.onPrimary,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      );
    }

    final videoController = controller!;

    return GestureDetector(
      onTap: onToggleControls,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Video Player
          Center(
            child: AspectRatio(
              aspectRatio: videoController.value.aspectRatio,
              child: VideoPlayer(videoController),
            ),
          ),

          // Double Tap Seeking zones (Invisible Left / Right detectors)
          Positioned.fill(
            child: Row(
              children: [
                Expanded(
                  child: GestureDetector(
                    behavior: HitTestBehavior.translucent,
                    onDoubleTap: () => onSeekRelative(-5),
                  ),
                ),
                Expanded(
                  child: GestureDetector(
                    behavior: HitTestBehavior.translucent,
                    onDoubleTap: () => onSeekRelative(5),
                  ),
                ),
              ],
            ),
          ),

          // Animated Seek Feedback Bubble (+5s / -5s)
          if (seekFeedback != null)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              decoration: BoxDecoration(
                color: Colors.black.withValues(alpha: 0.75),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: context.colors.tertiary.withValues(alpha: 0.4),
                ),
              ),
              child: Text(
                seekFeedback!,
                style: context.textTheme.titleMedium?.copyWith(
                  color: context.colors.tertiary,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),

          // Scoped live updates so controls & scrubber rebuild without
          // rebuilding the whole dialog on every video frame.
          Positioned.fill(
            child: ValueListenableBuilder<VideoPlayerValue>(
              valueListenable: videoController,
              builder: (context, value, _) {
                final isPlaying = value.isPlaying;
                final position = value.position;
                final duration = value.duration;
                final isCompleted =
                    duration > Duration.zero && position >= duration;
                final totalMs = duration.inMilliseconds.toDouble();
                final currentMs = isDragging
                    ? dragPositionMs
                    : position.inMilliseconds.toDouble().clamp(
                        0.0,
                        totalMs > 0 ? totalMs : 1.0,
                      );
                final displayPosition = isDragging
                    ? Duration(milliseconds: dragPositionMs.toInt())
                    : position;

                return Stack(
                  alignment: Alignment.center,
                  children: [
                    // Floating Center Controls: -5s | Play/Pause | +5s
                    if (showControls || !isPlaying)
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 18,
                          vertical: 10,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.black.withValues(alpha: 0.35),
                          borderRadius: BorderRadius.circular(50),
                          border: Border.all(
                            color: Colors.white.withValues(alpha: 0.15),
                          ),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            // Rewind 5 seconds
                            InkWell(
                              onTap: () => onSeekRelative(-5),
                              borderRadius: BorderRadius.circular(25),
                              child: Container(
                                width: 44,
                                height: 44,
                                decoration: BoxDecoration(
                                  color: Colors.white.withValues(alpha: 0.12),
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: Colors.white.withValues(alpha: 0.18),
                                  ),
                                ),
                                child: const Center(
                                  child: Icon(
                                    Icons.replay_5_rounded,
                                    color: Colors.white,
                                    size: 24,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 18),

                            // Big Center Play/Pause/Replay
                            InkWell(
                              onTap: onTogglePlayPause,
                              borderRadius: BorderRadius.circular(35),
                              child: Container(
                                width: 62,
                                height: 62,
                                decoration: BoxDecoration(
                                  color: context.colors.tertiary,
                                  shape: BoxShape.circle,
                                  boxShadow: [
                                    BoxShadow(
                                      color: context.colors.tertiary.withValues(
                                        alpha: 0.4,
                                      ),
                                      blurRadius: 16,
                                      offset: const Offset(0, 4),
                                    ),
                                  ],
                                ),
                                child: Center(
                                  child: Icon(
                                    isCompleted
                                        ? Icons.replay_rounded
                                        : (isPlaying
                                              ? Icons.pause_rounded
                                              : Icons.play_arrow_rounded),
                                    color: AppColors.midnightNavy,
                                    size: 34,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 18),

                            // Forward 5 seconds
                            InkWell(
                              onTap: () => onSeekRelative(5),
                              borderRadius: BorderRadius.circular(25),
                              child: Container(
                                width: 44,
                                height: 44,
                                decoration: BoxDecoration(
                                  color: Colors.white.withValues(alpha: 0.12),
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: Colors.white.withValues(alpha: 0.18),
                                  ),
                                ),
                                child: const Center(
                                  child: Icon(
                                    Icons.forward_5_rounded,
                                    color: Colors.white,
                                    size: 24,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),

                    // Bottom Bar (Progress Scrubber & Time)
                    if (showControls)
                      Positioned(
                        left: 0,
                        right: 0,
                        bottom: 0,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 12,
                          ),
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                Colors.transparent,
                                Colors.black.withValues(alpha: 0.65),
                              ],
                            ),
                          ),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              SliderTheme(
                                data: SliderTheme.of(context).copyWith(
                                  trackHeight: 3.5,
                                  trackShape:
                                      const RoundedRectSliderTrackShape(),
                                  activeTrackColor: context.colors.tertiary,
                                  inactiveTrackColor: Colors.white.withValues(
                                    alpha: 0.24,
                                  ),
                                  thumbColor: Colors.white,
                                  thumbShape: const RoundSliderThumbShape(
                                    enabledThumbRadius: 6.5,
                                    elevation: 3,
                                    pressedElevation: 6,
                                  ),
                                  overlayColor: context.colors.tertiary.withValues(
                                    alpha: 0.2,
                                  ),
                                  overlayShape: const RoundSliderOverlayShape(
                                    overlayRadius: 16,
                                  ),
                                ),
                                child: Slider(
                                  max: totalMs > 0 ? totalMs : 1.0,
                                  value: totalMs > 0
                                      ? currentMs.clamp(0.0, totalMs)
                                      : 0.0,
                                  onChangeStart: onScrubStart,
                                  onChanged: onScrubUpdate,
                                  onChangeEnd: onScrubEnd,
                                ),
                              ),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    '${_formatDuration(displayPosition)} / ${_formatDuration(duration)}',
                                    style: context.textTheme.labelLarge?.copyWith(
                                      color: context.colors.onPrimary,
                                    ),
                                  ),
                                  IconButton(
                                    onPressed: onToggleMute,
                                    icon: Icon(
                                      isMuted
                                          ? Icons.volume_off_rounded
                                          : Icons.volume_up_rounded,
                                      color: Colors.white,
                                      size: 22,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
