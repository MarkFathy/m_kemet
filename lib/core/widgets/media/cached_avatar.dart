import 'dart:async';
import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:m_kemet/core/extensions/context_extension.dart';
import 'package:m_kemet/core/network/auth_headers.dart';
import 'package:m_kemet/core/widgets/media/full_screen_image_viewer.dart';
import 'package:material_ui/material_ui.dart';

class CachedAvatar extends StatelessWidget {
  final double size;
  final String? imageUrl;
  final File? localFile;
  final IconData fallbackIcon;
  final double? fallbackIconSize;
  final BorderRadius? borderRadius;
  final bool enableFullScreenPreview;
  final int maxCacheDimension;
  final bool disableFade;

  const CachedAvatar({
    required this.size,
    super.key,
    this.imageUrl,
    this.localFile,
    this.fallbackIcon = Icons.person_rounded,
    this.fallbackIconSize,
    this.borderRadius,
    this.enableFullScreenPreview = false,
    this.maxCacheDimension = 320,
    this.disableFade = false,
  });

  @override
  Widget build(BuildContext context) {
    final trimmedUrl = imageUrl?.trim();
    final hasLocalFile = localFile != null;
    final hasRemoteUrl = trimmedUrl != null && trimmedUrl.isNotEmpty;
    final hasImage = hasLocalFile || hasRemoteUrl;
    final shape = borderRadius == null ? BoxShape.circle : BoxShape.rectangle;
    final iconSize = fallbackIconSize ?? (size * 0.52);

    Widget buildFallback() => DecoratedBox(
      decoration: BoxDecoration(
        color: context.colors.secondaryContainer,
        shape: shape,
        borderRadius: borderRadius,
      ),
      child: Center(
        child: Icon(
          fallbackIcon,
          size: iconSize,
          color: context.colors.primary,
        ),
      ),
    );

    Widget avatar;
    if (!hasImage) {
      avatar = buildFallback();
    } else {
      final cacheSize = (size * MediaQuery.devicePixelRatioOf(context))
          .round()
          .clamp(size.round(), maxCacheDimension);

      if (hasLocalFile) {
        avatar = DecoratedBox(
          decoration: BoxDecoration(
            color: context.colors.secondaryContainer,
            shape: shape,
            borderRadius: borderRadius,
            image: DecorationImage(
              image: ResizeImage(
                FileImage(localFile!),
                width: cacheSize,
                height: cacheSize,
              ),
              fit: BoxFit.cover,
              onError: (_, _) {},
            ),
          ),
        );
      } else {
        avatar = CachedNetworkImage(
          imageUrl: trimmedUrl!,
          httpHeaders: authHeaders(trimmedUrl),
          width: size,
          height: size,
          memCacheWidth: cacheSize,
          memCacheHeight: cacheSize,
          maxWidthDiskCache: cacheSize,
          maxHeightDiskCache: cacheSize,
          fadeInDuration: disableFade
              ? Duration.zero
              : const Duration(milliseconds: 500),
          fadeOutDuration: disableFade
              ? Duration.zero
              : const Duration(milliseconds: 1000),
          placeholderFadeInDuration: disableFade
              ? Duration.zero
              : const Duration(milliseconds: 500),
          imageBuilder: (context, imageProvider) => DecoratedBox(
            decoration: BoxDecoration(
              color: context.colors.secondaryContainer,
              shape: shape,
              borderRadius: borderRadius,
              image: DecorationImage(image: imageProvider, fit: BoxFit.cover),
            ),
          ),
          placeholder: (_, _) => buildFallback(),
          errorWidget: (_, _, _) => buildFallback(),
        );
      }
    }

    final sized = SizedBox(width: size, height: size, child: avatar);

    if (!enableFullScreenPreview || !hasImage) {
      return sized;
    }

    return GestureDetector(
      onTap: () => unawaited(
        FullScreenImageViewer.show(
          context,
          file: hasLocalFile ? localFile : null,
          imageUrl: hasRemoteUrl ? trimmedUrl : null,
        ),
      ),
      child: sized,
    );
  }
}
