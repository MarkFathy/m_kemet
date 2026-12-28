import 'dart:io';
import 'dart:isolate';
import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:image/image.dart' as img;
import 'package:video_compress_next/video_compress_next.dart';

/// Compresses media picked for upload:
///  - images are re-encoded to JPEG (max 1920px on the longest side, q82)
///    so they stay compact while matching standard backend MIME validators
///    (`jpg`, `jpeg`, `png`) instead of `.webp`
///  - videos are re-encoded to H.264 MP4 (max 720p, 30fps, 1.8 Mbps)
///
/// Any failure falls back to the original file so an upload never silently
/// stops working because of compression.
class MediaCompressionService {
  const MediaCompressionService();

  static const int _maxImageSide = 1920;
  static const int _jpegQuality = 82;
  static const int _videoBitrate = 1800000;

  /// Formats that convert safely to JPEG. HEIC/HEIF are excluded because the
  /// pure-Dart decoder cannot read them, and GIF because re-encoding would
  /// drop the animation. WebP is included so gallery WebP images are converted
  /// to widely-accepted JPEG before upload.
  static const Set<String> _convertibleImageExtensions = {
    'jpg',
    'jpeg',
    'png',
    'webp',
    'bmp',
    'tif',
    'tiff',
  };

  Future<File> compressImageForUpload(File file) async {
    final ext = _extension(file.path);
    if (!_convertibleImageExtensions.contains(ext)) {
      return file;
    }
    try {
      final bytes = await file.readAsBytes();
      final encoded = await Isolate.run(() => _encodeJpeg(bytes));
      if (encoded == null) return file;
      final isJpeg = ext == 'jpg' || ext == 'jpeg';
      if (isJpeg && !encoded.transformed && encoded.bytes.length >= bytes.length) {
        return file;
      }

      final output = File(
        '${Directory.systemTemp.path}${Platform.pathSeparator}'
        '${DateTime.now().microsecondsSinceEpoch}_'
        '${_baseNameWithoutExtension(file.path)}.jpg',
      );
      await output.writeAsBytes(encoded.bytes, flush: true);
      return output;
    } on Object catch (error) {
      debugPrint('MediaCompressionService: image conversion failed: $error');
      return file;
    }
  }

  Future<File?> compressVideoForUpload(File file) async {
    try {
      final task = VideoCompressor.compress(
        file.path,
        options: const CompressOptions(videoBitrate: _videoBitrate),
      );
      final info = await task.result;
      return File(info.path);
    } on Object catch (error) {
      debugPrint('MediaCompressionService: video compression failed: $error');
      return null;
    }
  }

  static ({Uint8List bytes, bool transformed})? _encodeJpeg(Uint8List bytes) {
    var image = img.decodeImage(bytes);
    if (image == null) return null;

    final orientation = image.exif.imageIfd.orientation;
    final needsOrientation = orientation != null && orientation != 1;
    // Camera photos carry their rotation in EXIF; bake it so the output JPEG
    // does not come out sideways.
    image = img.bakeOrientation(image);

    final longestSide = math.max(image.width, image.height);
    final needsResize = longestSide > _maxImageSide;
    if (needsResize) {
      image = image.width >= image.height
          ? img.copyResize(
              image,
              width: _maxImageSide,
              interpolation: img.Interpolation.average,
            )
          : img.copyResize(
              image,
              height: _maxImageSide,
              interpolation: img.Interpolation.average,
            );
    }

    return (
      bytes: img.encodeJpg(image, quality: _jpegQuality),
      transformed: needsOrientation || needsResize,
    );
  }

  static String _baseName(String path) => path.split(RegExp(r'[/\\]')).last;

  static String _baseNameWithoutExtension(String path) {
    final name = _baseName(path);
    final dot = name.lastIndexOf('.');
    return dot <= 0 ? name : name.substring(0, dot);
  }

  static String _extension(String path) {
    final name = _baseName(path);
    final dot = name.lastIndexOf('.');
    if (dot == -1 || dot == name.length - 1) return '';
    return name.substring(dot + 1).toLowerCase();
  }
}
