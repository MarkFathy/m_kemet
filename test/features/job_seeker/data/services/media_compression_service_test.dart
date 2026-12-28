import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as img;
import 'package:m_kemet/features/job_seeker/data/services/media_compression_service.dart';

void main() {
  late Directory tempDir;
  const service = MediaCompressionService();

  setUp(() async {
    tempDir = await Directory.systemTemp.createTemp('m_kemet_media_test');
  });

  tearDown(() async {
    if (tempDir.existsSync()) await tempDir.delete(recursive: true);
  });

  test('compressImageForUpload encodes PNG images as valid .jpg (not .webp)', () async {
    final sample = img.Image(width: 100, height: 80);
    img.fill(sample, color: img.ColorRgb8(20, 60, 120));
    final pngFile = File('${tempDir.path}/photo.png');
    await pngFile.writeAsBytes(img.encodePng(sample), flush: true);

    final compressed = await service.compressImageForUpload(pngFile);
    addTearDown(() async {
      if (compressed.path != pngFile.path && compressed.existsSync()) {
        await compressed.delete();
      }
    });

    expect(compressed.path.toLowerCase().endsWith('.jpg'), isTrue);
    final bytes = await compressed.readAsBytes();
    // JPEG magic bytes: FF D8 FF
    expect(bytes.length, greaterThan(3));
    expect(bytes[0], 0xFF);
    expect(bytes[1], 0xD8);
    expect(bytes[2], 0xFF);
  });

  test('compressImageForUpload leaves PDF files untouched', () async {
    final pdfFile = File('${tempDir.path}/resume.pdf');
    await pdfFile.writeAsBytes(const [0x25, 0x50, 0x44, 0x46], flush: true);

    final result = await service.compressImageForUpload(pdfFile);
    expect(result.path, pdfFile.path);
  });

  test(
    'compressImageForUpload keeps original JPEG when re-encoding would be larger',
    () async {
      final sample = img.Image(width: 64, height: 64);
      img.fill(sample, color: img.ColorRgb8(120, 120, 120));
      final jpgFile = File('${tempDir.path}/already_small.jpg');
      // Encode at low quality so q82 re-encode produces strictly more bytes.
      await jpgFile.writeAsBytes(
        img.encodeJpg(sample, quality: 10),
        flush: true,
      );

      final result = await service.compressImageForUpload(jpgFile);
      addTearDown(() async {
        if (result.path != jpgFile.path && result.existsSync()) {
          await result.delete();
        }
      });

      expect(result.path, jpgFile.path);
    },
  );
}
