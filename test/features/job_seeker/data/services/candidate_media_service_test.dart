import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:image_picker/image_picker.dart';
import 'package:m_kemet/features/job_seeker/data/services/candidate_media_service.dart';
import 'package:mocktail/mocktail.dart';

class _MockImagePicker extends Mock implements ImagePicker {}

void main() {
  late _MockImagePicker picker;

  setUp(() {
    picker = _MockImagePicker();
  });

  group('CandidateMediaServiceImpl.pickImage', () {
    test('maps camera_access_denied to cameraPermissionDenied', () async {
      when(
        () => picker.pickImage(
          source: ImageSource.camera,
          imageQuality: 85,
          maxWidth: 1600,
          maxHeight: 1600,
        ),
      ).thenThrow(PlatformException(code: 'camera_access_denied'));

      final service = CandidateMediaServiceImpl(imagePicker: picker);
      final result = await service.pickImage(source: ImageSource.camera);

      expect(result.isLeft(), isTrue);
      result.fold(
        (err) => expect(err, MediaPickError.cameraPermissionDenied),
        (_) => fail('expected Left'),
      );
    });

    test('maps gallery PlatformException to galleryPermissionDenied', () async {
      when(
        () => picker.pickImage(
          source: ImageSource.gallery,
          imageQuality: 85,
          maxWidth: 1600,
          maxHeight: 1600,
        ),
      ).thenThrow(PlatformException(code: 'photo_access_denied'));

      final service = CandidateMediaServiceImpl(imagePicker: picker);
      final result = await service.pickImage(source: ImageSource.gallery);

      result.fold(
        (err) => expect(err, MediaPickError.galleryPermissionDenied),
        (_) => fail('expected Left'),
      );
    });

    test('returns cancelled when user cancels picking', () async {
      when(
        () => picker.pickImage(
          source: ImageSource.gallery,
          imageQuality: 85,
          maxWidth: 1600,
          maxHeight: 1600,
        ),
      ).thenAnswer((_) async => null);

      final service = CandidateMediaServiceImpl(imagePicker: picker);
      final result = await service.pickImage(source: ImageSource.gallery);

      result.fold(
        (err) => expect(err, MediaPickError.cancelled),
        (_) => fail('expected Left'),
      );
    });
  });

  group('CandidateMediaServiceImpl.pickVideo', () {
    test('returns videoTooLong when video exceeds 60 seconds', () async {
      when(
        () => picker.pickVideo(
          source: ImageSource.gallery,
          maxDuration: const Duration(seconds: 60),
        ),
      ).thenAnswer((_) async => XFile('/tmp/long.mp4'));

      final service = CandidateMediaServiceImpl(
        imagePicker: picker,
        videoDurationReader: (_) async => const Duration(seconds: 61),
      );
      final result = await service.pickVideo(source: ImageSource.gallery);

      result.fold(
        (err) => expect(err, MediaPickError.videoTooLong),
        (_) => fail('expected Left'),
      );
    });

    test('returns PickedMediaFile when video is within 60 seconds', () async {
      when(
        () => picker.pickVideo(
          source: ImageSource.camera,
          maxDuration: const Duration(seconds: 60),
        ),
      ).thenAnswer((_) async => XFile('/tmp/intro.mp4'));

      final service = CandidateMediaServiceImpl(
        imagePicker: picker,
        videoDurationReader: (_) async => const Duration(seconds: 45),
      );
      final result = await service.pickVideo(source: ImageSource.camera);

      result.fold(
        (err) => fail('expected Right, got $err'),
        (picked) {
          expect(picked.filePath, '/tmp/intro.mp4');
          expect(picked.tempFileToDelete, isNull);
        },
      );
    });
  });

  group('CandidateMediaServiceImpl.scanPassport & cleanupTempFile', () {
    test('returns tempFileToDelete when enhancer creates a new file', () async {
      final service = CandidateMediaServiceImpl(
        imagePicker: picker,
        isAndroid: true,
        documentScannerFn: () async => ['/tmp/raw_scan.jpg'],
        documentEnhancerFn: (_) async => '/tmp/enhanced_scan.jpg',
      );

      final result = await service.scanPassport();
      result.fold(
        (err) => fail('expected Right, got $err'),
        (picked) {
          expect(picked.filePath, '/tmp/enhanced_scan.jpg');
          expect(picked.tempFileToDelete, '/tmp/enhanced_scan.jpg');
        },
      );
    });

    test('maps scanner exception to passportScanFailed', () async {
      final service = CandidateMediaServiceImpl(
        imagePicker: picker,
        isAndroid: true,
        documentScannerFn: () async => throw Exception('scanner error'),
      );

      final result = await service.scanPassport();
      result.fold(
        (err) => expect(err, MediaPickError.passportScanFailed),
        (_) => fail('expected Left'),
      );
    });

    test('cleanupTempFile deletes temp file only when distinct from original', () async {
      final deleted = <String>[];
      final service = CandidateMediaServiceImpl(
        imagePicker: picker,
        deleteFileFn: (path) async => deleted.add(path),
      );

      await service.cleanupTempFile('/tmp/raw.jpg', originalPath: '/tmp/raw.jpg');
      expect(deleted, isEmpty);

      await service.cleanupTempFile('/tmp/enhanced.jpg', originalPath: '/tmp/raw.jpg');
      expect(deleted, ['/tmp/enhanced.jpg']);
    });
  });
}
