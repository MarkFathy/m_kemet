import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:google_mlkit_document_scanner/google_mlkit_document_scanner.dart';
import 'package:image_picker/image_picker.dart';
import 'package:m_kemet/features/job_seeker/data/services/document_filter_helper.dart';
import 'package:video_player/video_player.dart';

part 'candidate_media_service.freezed.dart';

enum MediaPickError {
  cancelled,
  cameraPermissionDenied,
  galleryPermissionDenied,
  videoTooLong,
  passportScanFailed,
}

@freezed
abstract class PickedMediaFile with _$PickedMediaFile {
  const factory PickedMediaFile({
    required String filePath,
    String? tempFileToDelete,
  }) = _PickedMediaFile;
}

abstract interface class CandidateMediaService {
  Future<Either<MediaPickError, PickedMediaFile>> pickImage({
    required ImageSource source,
  });

  Future<Either<MediaPickError, PickedMediaFile>> pickVideo({
    required ImageSource source,
    Duration maxDuration = const Duration(seconds: 60),
  });

  Future<Either<MediaPickError, PickedMediaFile>> scanPassport();

  Future<Either<MediaPickError, PickedMediaFile>> pickDocumentFile({
    List<String> allowedExtensions = const ['pdf', 'doc', 'docx'],
  });

  Future<void> cleanupTempFile(
    String? tempPath, {
    String? originalPath,
  });
}

final class CandidateMediaServiceImpl implements CandidateMediaService {
  final ImagePicker _imagePicker;
  final Future<Duration?> Function(String path) _videoDurationReader;
  final Future<List<String>?> Function() _documentScannerFn;
  final Future<String> Function(String path) _documentEnhancerFn;
  final Future<String?> Function(List<String> allowedExtensions)
  _documentFilePickerFn;
  final Future<void> Function(String path) _deleteFileFn;
  final bool _isAndroid;

  CandidateMediaServiceImpl({
    ImagePicker? imagePicker,
    Future<Duration?> Function(String path)? videoDurationReader,
    Future<List<String>?> Function()? documentScannerFn,
    Future<String> Function(String path)? documentEnhancerFn,
    Future<String?> Function(List<String> allowedExtensions)?
    documentFilePickerFn,
    Future<void> Function(String path)? deleteFileFn,
    bool? isAndroid,
  }) : _imagePicker = imagePicker ?? ImagePicker(),
       _videoDurationReader = videoDurationReader ?? _defaultReadVideoDuration,
       _documentScannerFn = documentScannerFn ?? _defaultScanDocument,
       _documentEnhancerFn =
           documentEnhancerFn ?? DocumentFilterHelper.processCamScannerImage,
       _documentFilePickerFn = documentFilePickerFn ?? _defaultPickDocumentFile,
       _deleteFileFn = deleteFileFn ?? _defaultDeleteFile,
       _isAndroid = isAndroid ?? Platform.isAndroid;

  @override
  Future<Either<MediaPickError, PickedMediaFile>> pickImage({
    required ImageSource source,
  }) async {
    try {
      final picked = await _imagePicker.pickImage(
        source: source,
        imageQuality: 85,
        maxWidth: 1600,
        maxHeight: 1600,
      );
      if (picked == null) {
        return const Left(MediaPickError.cancelled);
      }
      return Right(PickedMediaFile(filePath: picked.path));
    } on PlatformException catch (e) {
      final isCameraDenied =
          e.code == 'camera_access_denied' || source == ImageSource.camera;
      return Left(
        isCameraDenied
            ? MediaPickError.cameraPermissionDenied
            : MediaPickError.galleryPermissionDenied,
      );
    } on Object catch (_) {
      return Left(
        source == ImageSource.camera
            ? MediaPickError.cameraPermissionDenied
            : MediaPickError.galleryPermissionDenied,
      );
    }
  }

  @override
  Future<Either<MediaPickError, PickedMediaFile>> pickVideo({
    required ImageSource source,
    Duration maxDuration = const Duration(seconds: 60),
  }) async {
    final XFile? picked;
    try {
      picked = await _imagePicker.pickVideo(
        source: source,
        maxDuration: maxDuration,
      );
    } on PlatformException catch (e) {
      final isCameraDenied =
          e.code == 'camera_access_denied' || source == ImageSource.camera;
      return Left(
        isCameraDenied
            ? MediaPickError.cameraPermissionDenied
            : MediaPickError.galleryPermissionDenied,
      );
    } on Object catch (_) {
      return Left(
        source == ImageSource.camera
            ? MediaPickError.cameraPermissionDenied
            : MediaPickError.galleryPermissionDenied,
      );
    }

    if (picked == null) {
      return const Left(MediaPickError.cancelled);
    }

    final duration = await _videoDurationReader(picked.path);
    if (duration != null && duration.inSeconds > maxDuration.inSeconds) {
      return const Left(MediaPickError.videoTooLong);
    }

    return Right(PickedMediaFile(filePath: picked.path));
  }

  @override
  Future<Either<MediaPickError, PickedMediaFile>> scanPassport() async {
    if (!_isAndroid) {
      return pickImage(source: ImageSource.camera);
    }

    try {
      final images = await _documentScannerFn();
      if (images == null || images.isEmpty) {
        return const Left(MediaPickError.cancelled);
      }
      final originalPath = images.first;
      final enhancedPath = await _documentEnhancerFn(originalPath);
      return Right(
        PickedMediaFile(
          filePath: enhancedPath,
          tempFileToDelete: enhancedPath != originalPath ? enhancedPath : null,
        ),
      );
    } on Object catch (e) {
      debugPrint('CandidateMediaService: passport scan failed: $e');
      return const Left(MediaPickError.passportScanFailed);
    }
  }

  @override
  Future<Either<MediaPickError, PickedMediaFile>> pickDocumentFile({
    List<String> allowedExtensions = const ['pdf', 'doc', 'docx'],
  }) async {
    final path = await _documentFilePickerFn(allowedExtensions);
    if (path == null || path.isEmpty) {
      return const Left(MediaPickError.cancelled);
    }
    return Right(PickedMediaFile(filePath: path));
  }

  @override
  Future<void> cleanupTempFile(
    String? tempPath, {
    String? originalPath,
  }) async {
    if (tempPath == null || tempPath.isEmpty || tempPath == originalPath) {
      return;
    }
    try {
      await _deleteFileFn(tempPath);
    } on Object catch (_) {}
  }

  static Future<Duration?> _defaultReadVideoDuration(String path) async {
    VideoPlayerController? controller;
    try {
      controller = VideoPlayerController.file(File(path));
      await controller.initialize();
      return controller.value.duration;
    } on Object catch (_) {
      return null;
    } finally {
      await controller?.dispose();
    }
  }

  static Future<List<String>?> _defaultScanDocument() async {
    final scanner = DocumentScanner(
      options: DocumentScannerOptions(
        documentFormats: {DocumentFormat.jpeg},
      ),
    );
    try {
      final result = await scanner.scanDocument();
      return result.images;
    } finally {
      await scanner.close();
    }
  }

  static Future<String?> _defaultPickDocumentFile(
    List<String> allowedExtensions,
  ) async {
    final picked = await FilePicker.pickFile(
      type: FileType.custom,
      allowedExtensions: allowedExtensions,
    );
    return picked?.path;
  }

  static Future<void> _defaultDeleteFile(String path) async {
    final file = File(path);
    if (file.existsSync()) {
      await file.delete();
    }
  }
}
