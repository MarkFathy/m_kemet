import 'dart:async';
import 'dart:io';

import 'package:m_kemet/generated/l10n.dart';
import 'package:m_kemet/src/core/extensions/context_extension.dart';
import 'package:m_kemet/src/core/network/auth_headers.dart';
import 'package:m_kemet/src/core/responsive/responsive.dart';
import 'package:m_kemet/src/core/theme/color_manager.dart';
import 'package:m_kemet/src/core/widgets/media/video_player_area.dart';
import 'package:material_ui/material_ui.dart';
import 'package:video_player/video_player.dart';

class VideoPreviewModal extends StatefulWidget {
  final File? file;
  final String? videoUrl;
  final String? title;
  final VoidCallback? onChange;

  const VideoPreviewModal({
    super.key,
    this.file,
    this.videoUrl,
    this.title,
    this.onChange,
  });

  static Future<void> show(
    BuildContext context, {
    File? file,
    String? videoUrl,
    String? title,
    VoidCallback? onChange,
  }) => showDialog(
    context: context,
    barrierColor: Colors.black.withValues(alpha: 0.65),
    builder: (ctx) => VideoPreviewModal(
      file: file,
      videoUrl: videoUrl,
      title: title,
      onChange: onChange,
    ),
  );

  @override
  State<VideoPreviewModal> createState() => _VideoPreviewModalState();
}

class _VideoPreviewModalState extends State<VideoPreviewModal> {
  VideoPlayerController? _controller;
  bool _isInitialized = false;
  bool _hasError = false;
  bool _showControls = true;
  bool _isMuted = false;
  String? _seekFeedback;
  bool _isDragging = false;
  double _dragPositionMs = 0.0;

  @override
  void initState() {
    super.initState();
    unawaited(_initVideo());
  }

  Future<void> _initVideo() async {
    try {
      VideoPlayerController? controller;
      if (widget.file != null && widget.file!.existsSync()) {
        controller = VideoPlayerController.file(widget.file!);
      } else if (widget.videoUrl != null && widget.videoUrl!.isNotEmpty) {
        final uri = Uri.tryParse(widget.videoUrl!);
        controller = VideoPlayerController.networkUrl(
          uri ?? Uri.parse(widget.videoUrl!),
          httpHeaders: authHeaders(widget.videoUrl!),
        );
      }

      if (controller != null) {
        _controller = controller;
        await controller.initialize();
        if (!mounted) return;
        setState(() {
          _isInitialized = true;
        });
        unawaited(controller.play());
      } else {
        if (mounted) setState(() => _hasError = true);
      }
    } on Object catch (_) {
      if (mounted) setState(() => _hasError = true);
    }
  }

  @override
  void dispose() {
    unawaited(_controller?.dispose());
    super.dispose();
  }

  void _togglePlayPause() {
    if (_controller == null || !_isInitialized) return;
    setState(() {
      if (_controller!.value.isPlaying) {
        unawaited(_controller!.pause());
      } else {
        if (_controller!.value.position >= _controller!.value.duration) {
          unawaited(_controller!.seekTo(Duration.zero));
        }
        unawaited(_controller!.play());
      }
    });
  }

  void _seekRelative(int seconds) {
    if (_controller == null || !_isInitialized) return;
    final current = _controller!.value.position;
    final total = _controller!.value.duration;
    final target = current + Duration(seconds: seconds);
    final clamped = target < Duration.zero
        ? Duration.zero
        : (target > total ? total : target);

    unawaited(_controller!.seekTo(clamped));
    setState(() {
      _seekFeedback = seconds > 0
          ? S.of(context).seconds5Forward
          : S.of(context).seconds5Backward;
    });

    Future.delayed(const Duration(milliseconds: 700), () {
      if (mounted) {
        setState(() {
          _seekFeedback = null;
        });
      }
    });
  }

  void _toggleMute() {
    if (_controller == null || !_isInitialized) return;
    setState(() {
      _isMuted = !_isMuted;
      unawaited(_controller!.setVolume(_isMuted ? 0.0 : 1.0));
    });
  }

  void _onScrubStart(double value) {
    setState(() {
      _isDragging = true;
      _dragPositionMs = value;
    });
  }

  void _onScrubUpdate(double value) {
    setState(() {
      _dragPositionMs = value;
    });
  }

  void _onScrubEnd(double value) {
    unawaited(
      _controller?.seekTo(Duration(milliseconds: value.toInt())).then((_) {
        if (mounted) {
          setState(() {
            _isDragging = false;
          });
        }
      }),
    );
  }

  @override
  Widget build(BuildContext context) {
    final titleText = widget.title ?? S.of(context).watchVideo;
    final maxModalHeight = MediaQuery.sizeOf(context).height * 0.75;

    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 20),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: Responsive.modalMaxWidth),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(24),
          child: Container(
            width: double.infinity,
            constraints: BoxConstraints(maxHeight: maxModalHeight),
            decoration: BoxDecoration(
              color: AppColors.darkModalSurface,
              borderRadius: BorderRadius.circular(24),
              border: Border.all(
                color: Colors.white.withValues(alpha: 0.12),
                width: 1,
              ),
            ),
            child: Column(
              children: [
                // ── Top Header ──────────────────────────────────────────
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 14,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.darkModalHeader.withValues(alpha: 0.5),
                    border: Border(
                      bottom: BorderSide(
                        color: Colors.white.withValues(alpha: 0.08),
                        width: 1,
                      ),
                    ),
                  ),
                  child: Row(
                    children: [
                      InkWell(
                        onTap: () => Navigator.pop(context),
                        borderRadius: BorderRadius.circular(10),
                        child: Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: const Icon(
                            Icons.close_rounded,
                            color: Colors.white,
                            size: 20,
                          ),
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              titleText,
                              style: context.textTheme.titleMedium?.copyWith(
                                color: context.colors.onPrimary,
                                fontWeight: FontWeight.w700,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            Text(
                              S.of(context).watchVideo,
                              style: context.textTheme.labelMedium?.copyWith(
                                color: context.colors.onSurfaceVariant,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),
                      if (widget.onChange != null)
                        InkWell(
                          onTap: () {
                            Navigator.pop(context);
                            widget.onChange!();
                          },
                          borderRadius: BorderRadius.circular(10),
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: context.colors.tertiary.withValues(alpha: 0.15),
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(
                                color: context.colors.tertiary.withValues(alpha: 0.3),
                              ),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(
                                  Icons.refresh_rounded,
                                  color: AppColors.skyBlue,
                                  size: 16,
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  S.of(context).changeMedia,
                                  style: context.textTheme.labelLarge?.copyWith(
                                    color: context.colors.tertiary,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                    ],
                  ),
                ),

                // ── Player Viewport ─────────────────────────────────────
                Expanded(
                  child: ColoredBox(
                    color: Colors.black,
                    child: VideoPlayerArea(
                      controller: _controller,
                      isInitialized: _isInitialized,
                      hasError: _hasError,
                      showControls: _showControls,
                      isMuted: _isMuted,
                      isDragging: _isDragging,
                      dragPositionMs: _dragPositionMs,
                      seekFeedback: _seekFeedback,
                      onToggleControls: () => setState(() {
                        _showControls = !_showControls;
                      }),
                      onSeekRelative: _seekRelative,
                      onTogglePlayPause: _togglePlayPause,
                      onToggleMute: _toggleMute,
                      onScrubStart: _onScrubStart,
                      onScrubUpdate: _onScrubUpdate,
                      onScrubEnd: _onScrubEnd,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
