import 'dart:convert';
import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/foundation.dart';
import 'package:m_kemet/gen/assets.gen.dart';
import 'package:m_kemet/src/core/extensions/context_extension.dart';
import 'package:material_ui/material_ui.dart';

class UserProfileAvatar extends StatelessWidget {
  static const int _maxCacheEntries = 20;
  static final Map<String, Uint8List> _base64Cache = {};

  final File? imageFile;
  final String? imageUrl;
  final double radius;
  final double borderWidth;
  final Color? borderColor;
  final VoidCallback? onTap;

  const UserProfileAvatar({
    super.key,
    this.imageFile,
    this.imageUrl,
    this.radius = 18,
    this.borderWidth = 2,
    this.borderColor,
    this.onTap,
  });

  Uint8List? _getDecodedBase64(String dataUrl) {
    if (_base64Cache.containsKey(dataUrl)) {
      return _base64Cache[dataUrl];
    }
    try {
      final base64Str = dataUrl.split(',').last;
      final bytes = base64Decode(base64Str);
      // Bound the static cache so avatars do not accumulate for app lifetime.
      if (_base64Cache.length >= _maxCacheEntries) {
        _base64Cache.remove(_base64Cache.keys.first);
      }
      _base64Cache[dataUrl] = bytes;
      return bytes;
    } on Object catch (_) {
      return null;
    }
  }

  @override
  Widget build(BuildContext context) {
    final diameter = radius * 2;
    final cacheExtent = (diameter * MediaQuery.devicePixelRatioOf(context))
        .round()
        .clamp(1, 2048);

    Widget imageWidget;
    if (imageFile != null) {
      imageWidget = Image.file(
        imageFile!,
        width: diameter,
        height: diameter,
        cacheWidth: cacheExtent,
        cacheHeight: cacheExtent,
        fit: BoxFit.cover,
        gaplessPlayback: true,
      );
    } else if (imageUrl != null && imageUrl!.isNotEmpty) {
      if (imageUrl!.startsWith('data:image')) {
        final bytes = _getDecodedBase64(imageUrl!);
        if (bytes != null) {
          imageWidget = Image.memory(
            bytes,
            width: diameter,
            height: diameter,
            cacheWidth: cacheExtent,
            cacheHeight: cacheExtent,
            fit: BoxFit.cover,
            gaplessPlayback: true,
          );
        } else {
          imageWidget = Image.asset(
            Assets.pngs.userimage.path,
            width: diameter,
            height: diameter,
            cacheWidth: cacheExtent,
            cacheHeight: cacheExtent,
            fit: BoxFit.cover,
            gaplessPlayback: true,
          );
        }
      } else {
        imageWidget = CachedNetworkImage(
          imageUrl: imageUrl!,
          width: diameter,
          height: diameter,
          memCacheWidth: cacheExtent,
          memCacheHeight: cacheExtent,
          fit: BoxFit.cover,
          fadeInDuration: Duration.zero,
          fadeOutDuration: Duration.zero,
          useOldImageOnUrlChange: true,
          placeholder: (context, url) => Image.asset(
            Assets.pngs.userimage.path,
            width: diameter,
            height: diameter,
            cacheWidth: cacheExtent,
            cacheHeight: cacheExtent,
            fit: BoxFit.cover,
            gaplessPlayback: true,
          ),
          errorWidget: (context, url, error) => Image.asset(
            Assets.pngs.userimage.path,
            width: diameter,
            height: diameter,
            cacheWidth: cacheExtent,
            cacheHeight: cacheExtent,
            fit: BoxFit.cover,
            gaplessPlayback: true,
          ),
        );
      }
    } else {
      imageWidget = Image.asset(
        Assets.pngs.userimage.path,
        width: diameter,
        height: diameter,
        cacheWidth: cacheExtent,
        cacheHeight: cacheExtent,
        fit: BoxFit.cover,
        gaplessPlayback: true,
      );
    }

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(2),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(
            color: borderColor ?? context.colors.primary,
            width: borderWidth,
          ),
        ),
        child: ClipOval(
          child: SizedBox(
            width: diameter,
            height: diameter,
            child: imageWidget,
          ),
        ),
      ),
    );
  }
}
