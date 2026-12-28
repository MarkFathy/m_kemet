import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/services.dart';
import 'package:m_kemet/core/extensions/context_extension.dart';
import 'package:m_kemet/core/network/auth_headers.dart';
import 'package:m_kemet/core/theme/app_sizes.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:material_ui/material_ui.dart';

class FullScreenImageViewer extends StatefulWidget {
  final File? file;
  final String? imageUrl;

  const FullScreenImageViewer({super.key, this.file, this.imageUrl});

  static Future<void> show(
    BuildContext context, {
    File? file,
    String? imageUrl,
  }) async {
    await Navigator.of(context, rootNavigator: true).push<void>(
      PageRouteBuilder<void>(
        transitionDuration: const Duration(milliseconds: 220),
        reverseTransitionDuration: const Duration(milliseconds: 180),
        pageBuilder: (context, animation, secondaryAnimation) =>
            FullScreenImageViewer(file: file, imageUrl: imageUrl),
        transitionsBuilder: (context, animation, secondaryAnimation, child) =>
            FadeTransition(opacity: animation, child: child),
      ),
    );
  }

  @override
  State<FullScreenImageViewer> createState() => _FullScreenImageViewerState();
}

class _FullScreenImageViewerState extends State<FullScreenImageViewer> {
  static const double _zoomedScale = 2.5;

  final TransformationController _controller = TransformationController();
  Offset _doubleTapPosition = Offset.zero;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  bool get _isZoomed => _controller.value.getMaxScaleOnAxis() > 1.01;

  void _handleTap() {
    // Keep the page open while zoomed so the user can pan the image.
    if (_isZoomed) return;
    unawaited(Navigator.of(context).maybePop());
  }

  void _toggleZoom() {
    if (_isZoomed) {
      _controller.value = Matrix4.identity();
      return;
    }
    _controller.value = Matrix4.identity()
      ..translateByDouble(
        -_doubleTapPosition.dx * (_zoomedScale - 1),
        -_doubleTapPosition.dy * (_zoomedScale - 1),
        0,
        1,
      )
      ..scaleByDouble(_zoomedScale, _zoomedScale, _zoomedScale, 1);
  }

  @override
  Widget build(BuildContext context) => AnnotatedRegion<SystemUiOverlayStyle>(
    value: SystemUiOverlayStyle.light,
    child: Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          Positioned.fill(
            child: GestureDetector(
              onTap: _handleTap,
              onDoubleTapDown: (details) =>
                  _doubleTapPosition = details.localPosition,
              onDoubleTap: _toggleZoom,
              child: InteractiveViewer(
                transformationController: _controller,
                minScale: 1,
                maxScale: 4,
                child: SizedBox.expand(
                  child: Center(
                    child: _FullScreenImageBody(
                      file: widget.file,
                      imageUrl: widget.imageUrl,
                    ),
                  ),
                ),
              ),
            ),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(AppPadding.pH12),
              child: Align(
                alignment: AlignmentDirectional.topStart,
                child: Material(
                  color: Colors.black45,
                  shape: const CircleBorder(),
                  child: IconButton(
                    onPressed: () => Navigator.of(context).maybePop(),
                    tooltip: MaterialLocalizations.of(
                      context,
                    ).closeButtonTooltip,
                    icon: const Icon(
                      Icons.close_rounded,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    ),
  );
}

class _FullScreenImageBody extends StatelessWidget {
  final File? file;
  final String? imageUrl;

  const _FullScreenImageBody({this.file, this.imageUrl});

  @override
  Widget build(BuildContext context) {
    final localFile = file;
    if (localFile != null && localFile.existsSync()) {
      return Image.file(localFile, fit: BoxFit.contain, gaplessPlayback: true);
    }

    final url = imageUrl?.trim();
    if (url != null && url.isNotEmpty) {
      if (url.startsWith('data:image')) {
        final bytes = _decodeDataUrl(url);
        if (bytes != null) {
          return Image.memory(
            bytes,
            fit: BoxFit.contain,
            gaplessPlayback: true,
          );
        }
      } else {
        final maxMemWidth = (MediaQuery.sizeOf(context).width *
                MediaQuery.devicePixelRatioOf(context))
            .round()
            .clamp(512, 2048);
        return CachedNetworkImage(
          imageUrl: url,
          httpHeaders: authHeaders(url),
          memCacheWidth: maxMemWidth,
          fit: BoxFit.contain,
          placeholder: (context, url) => Center(
            child: CircularProgressIndicator(color: context.colors.tertiary),
          ),
          errorWidget: (context, url, error) => Column(
            mainAxisSize: MainAxisSize.min,
            spacing: 8,
            children: [
              const Icon(
                Icons.broken_image_rounded,
                color: Colors.white54,
                size: 48,
              ),
              Text(
                S.of(context).failedToLoadImage,
                style: context.textTheme.bodyMedium?.copyWith(
                  color: Colors.white70,
                ),
              ),
            ],
          ),
        );
      }
    }

    return const Icon(
      Icons.broken_image_rounded,
      color: Colors.white54,
      size: 48,
    );
  }

  Uint8List? _decodeDataUrl(String dataUrl) {
    try {
      return base64Decode(dataUrl.split(',').last);
    } on FormatException {
      return null;
    }
  }
}
