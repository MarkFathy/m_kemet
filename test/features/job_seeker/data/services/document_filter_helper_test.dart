import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as img;
import 'package:m_kemet/features/job_seeker/data/services/document_filter_helper.dart';

void main() {
  group('DocumentFilterHelper', () {
    late Directory tempDir;

    setUp(() async {
      tempDir = await Directory.systemTemp.createTemp('doc_filter_test_');
    });

    tearDown(() async {
      if (tempDir.existsSync()) {
        await tempDir.delete(recursive: true);
      }
    });

    test('returns original path when file does not exist', () async {
      final missing = '${tempDir.path}/missing.jpg';
      final result = await DocumentFilterHelper.processCamScannerImage(missing);
      expect(result, missing);
    });

    test('returns original path when file bytes are not a valid image', () async {
      final badFile = File('${tempDir.path}/invalid.jpg')
        ..writeAsBytesSync([1, 2, 3, 4, 5]);
      final result = await DocumentFilterHelper.processCamScannerImage(
        badFile.path,
      );
      expect(result, badFile.path);
    });

    test('enhances a valid image and writes *_enhanced.jpg output', () async {
      final sample = img.Image(width: 40, height: 40);
      img.fill(sample, color: img.ColorRgb8(210, 210, 210));
      for (var x = 10; x < 30; x++) {
        sample.setPixelRgb(x, 20, 30, 30, 30);
      }

      final inputFile = File('${tempDir.path}/doc.png')
        ..writeAsBytesSync(img.encodePng(sample));

      final outPath = await DocumentFilterHelper.processCamScannerImage(
        inputFile.path,
      );

      expect(outPath, endsWith('_enhanced.jpg'));
      expect(File(outPath).existsSync(), isTrue);
      final decoded = img.decodeJpg(File(outPath).readAsBytesSync());
      expect(decoded, isNotNull);
      expect(decoded!.width, 40);
      expect(decoded.height, 40);
    });

    test('returns original path safely for a 1x1 image without throwing', () async {
      final tiny = img.Image(width: 1, height: 1);
      img.fill(tiny, color: img.ColorRgb8(120, 120, 120));
      final inputFile = File('${tempDir.path}/tiny.png')
        ..writeAsBytesSync(img.encodePng(tiny));

      final outPath = await DocumentFilterHelper.processCamScannerImage(
        inputFile.path,
      );

      expect(outPath, inputFile.path);
    });

    test(
      'writes enhanced output to systemTemp when path has dot in parent dir and no filename extension',
      () async {
        final dottedDir = Directory('${tempDir.path}/com.mkemet.cache')
          ..createSync(recursive: true);
        final sample = img.Image(width: 30, height: 30);
        img.fill(sample, color: img.ColorRgb8(200, 200, 200));
        final inputFile = File('${dottedDir.path}/scan_no_ext')
          ..writeAsBytesSync(img.encodePng(sample));

        final outPath = await DocumentFilterHelper.processCamScannerImage(
          inputFile.path,
        );
        addTearDown(() async {
          final out = File(outPath);
          if (out.path != inputFile.path && out.existsSync()) {
            await out.delete();
          }
        });

        expect(outPath, isNot(inputFile.path));
        expect(outPath, endsWith('_enhanced.jpg'));
        expect(
          File(outPath).parent.absolute.path,
          Directory.systemTemp.absolute.path,
        );
        expect(File(outPath).existsSync(), isTrue);
      },
    );
  });
}
