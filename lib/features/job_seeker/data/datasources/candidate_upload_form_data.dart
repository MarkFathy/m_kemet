import 'dart:io';

import 'package:dio/dio.dart';

/// Explicit multipart `FormData` & MIME mapping for candidate uploads.
abstract final class CandidateUploadFormData {
  static Future<FormData> forDocument({
    required String documentType,
    required File file,
  }) async {
    final fileName = extractFileName(file.path);
    return FormData.fromMap({
      'document_type': documentType,
      'file': await MultipartFile.fromFile(
        file.path,
        filename: fileName,
        contentType: mediaTypeForFile(fileName),
      ),
    });
  }

  static Future<FormData> forIntroVideo({
    required File videoFile,
    int? durationSeconds,
  }) async {
    final fileName = extractFileName(videoFile.path);
    final fields = <String, dynamic>{
      'video': await MultipartFile.fromFile(
        videoFile.path,
        filename: fileName,
        contentType: mediaTypeForFile(fileName, fallbackMime: 'video/mp4'),
      ),
    };
    if (durationSeconds != null) {
      fields['duration_seconds'] = durationSeconds;
    }
    return FormData.fromMap(fields);
  }

  static String extractFileName(String path) =>
      path.split(RegExp(r'[/\\]')).last;

  static DioMediaType? mediaTypeForFile(
    String fileName, {
    String? fallbackMime,
  }) {
    final dot = fileName.lastIndexOf('.');
    if (dot == -1 || dot == fileName.length - 1) {
      return fallbackMime != null ? DioMediaType.parse(fallbackMime) : null;
    }
    final ext = fileName.substring(dot + 1).toLowerCase();
    return switch (ext) {
      'jpg' || 'jpeg' => DioMediaType('image', 'jpeg'),
      'png' => DioMediaType('image', 'png'),
      'webp' => DioMediaType('image', 'webp'),
      'gif' => DioMediaType('image', 'gif'),
      'heic' => DioMediaType('image', 'heic'),
      'heif' => DioMediaType('image', 'heif'),
      'pdf' => DioMediaType('application', 'pdf'),
      'doc' => DioMediaType('application', 'msword'),
      'docx' => DioMediaType(
        'application',
        'vnd.openxmlformats-officedocument.wordprocessingml.document',
      ),
      'mp4' || 'm4v' => DioMediaType('video', 'mp4'),
      'mov' => DioMediaType('video', 'quicktime'),
      'avi' => DioMediaType('video', 'x-msvideo'),
      'webm' => DioMediaType('video', 'webm'),
      '3gp' => DioMediaType('video', '3gpp'),
      'mkv' => DioMediaType('video', 'x-matroska'),
      _ => fallbackMime != null ? DioMediaType.parse(fallbackMime) : null,
    };
  }
}
