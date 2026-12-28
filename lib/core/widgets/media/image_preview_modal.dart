import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:m_kemet/core/extensions/context_extension.dart';
import 'package:m_kemet/core/network/auth_headers.dart';
import 'package:m_kemet/core/theme/color_manager.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:material_ui/material_ui.dart';

class ImagePreviewModal extends StatelessWidget {
  final File? file;
  final String? imageUrl;
  final String title;
  final VoidCallback? onChange;

  const ImagePreviewModal({
    required this.title,
    super.key,
    this.file,
    this.imageUrl,
    this.onChange,
  });

  static Future<void> show(
    BuildContext context, {
    required String title,
    File? file,
    String? imageUrl,
    VoidCallback? onChange,
  }) => showDialog(
    context: context,
    barrierColor: Colors.black.withValues(alpha: 0.85),
    builder: (ctx) => ImagePreviewModal(
      file: file,
      imageUrl: imageUrl,
      title: title,
      onChange: onChange,
    ),
  );

  @override
  Widget build(BuildContext context) {
    final maxImageHeight = MediaQuery.sizeOf(context).height * 0.65;

    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 640),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // ── Top Header ──────────────────────────────────────────
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: const BoxDecoration(
                color: AppColors.midnightNavy,
                borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
              ),
              child: Row(
                children: [
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(
                      Icons.close_rounded,
                      color: Colors.white,
                      size: 22,
                    ),
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(
                      minWidth: 44,
                      minHeight: 44,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      title,
                      style: context.textTheme.titleMedium?.copyWith(
                        color: context.colors.onPrimary,
                        fontWeight: FontWeight.w700,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  if (onChange != null)
                    TextButton.icon(
                      onPressed: () {
                        Navigator.pop(context);
                        onChange!();
                      },
                      icon: const Icon(
                        Icons.refresh_rounded,
                        color: AppColors.skyBlue,
                        size: 18,
                      ),
                      label: Text(
                        S.of(context).changeImageAction,
                        style: context.textTheme.titleSmall?.copyWith(
                          color: context.colors.tertiary,
                        ),
                      ),
                    ),
                ],
              ),
            ),

            // ── Image Viewer Body ───────────────────────────────────
            Flexible(
              child: Container(
                width: double.infinity,
                constraints: BoxConstraints(maxHeight: maxImageHeight),
                clipBehavior: Clip.antiAlias,
                decoration: const BoxDecoration(
                  color: AppColors.midnightNavy,
                  borderRadius: BorderRadius.vertical(
                    bottom: Radius.circular(16),
                  ),
                ),
                child: InteractiveViewer(
                  maxScale: 4.0,
                  child: Center(
                    child: _PreviewImageBody(file: file, imageUrl: imageUrl),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PreviewImageBody extends StatelessWidget {
  final File? file;
  final String? imageUrl;

  const _PreviewImageBody({this.file, this.imageUrl});

  @override
  Widget build(BuildContext context) {
    if (file != null && file!.existsSync()) {
      return Image.file(file!, fit: BoxFit.contain);
    }
    if (imageUrl != null && imageUrl!.isNotEmpty) {
      final maxMemWidth = (MediaQuery.sizeOf(context).width *
              MediaQuery.devicePixelRatioOf(context))
          .round()
          .clamp(512, 2048);
      return CachedNetworkImage(
        imageUrl: imageUrl!,
        httpHeaders: authHeaders(imageUrl!),
        memCacheWidth: maxMemWidth,
        fit: BoxFit.contain,
        placeholder: (context, url) => Center(
          child: CircularProgressIndicator(color: context.colors.tertiary),
        ),
        errorWidget: (context, url, error) => Column(
          mainAxisAlignment: MainAxisAlignment.center,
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
                color: context.colors.onPrimary,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      );
    }
    return Center(
      child: Text(
        S.of(context).noImageToDisplay,
        style: context.textTheme.bodyMedium?.copyWith(
          color: context.colors.onPrimary,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}
