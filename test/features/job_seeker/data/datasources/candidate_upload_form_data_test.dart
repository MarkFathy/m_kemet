import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:m_kemet/features/job_seeker/data/datasources/candidate_upload_form_data.dart';

void main() {
  late Directory tempDir;

  setUp(() async {
    tempDir = await Directory.systemTemp.createTemp('m_kemet_form_data_test');
  });

  tearDown(() async {
    if (tempDir.existsSync()) await tempDir.delete(recursive: true);
  });

  test('buildDocumentFormData sets document_type, file field, and MIME type', () async {
    final pdf = File('${tempDir.path}/resume.pdf')..writeAsBytesSync([1, 2, 3]);
    final formData = await CandidateUploadFormData.forDocument(
      documentType: 'cv',
      file: pdf,
    );

    expect(
      formData.fields.any((e) => e.key == 'document_type' && e.value == 'cv'),
      isTrue,
    );
    final fileEntry = formData.files.singleWhere((e) => e.key == 'file');
    expect(fileEntry.value.filename, 'resume.pdf');
    expect(fileEntry.value.contentType?.mimeType, 'application/pdf');
  });

  test('buildVideoFormData sets video field, duration_seconds, and MIME type', () async {
    final video = File('${tempDir.path}/intro.mov')..writeAsBytesSync([1, 2, 3]);
    final formData = await CandidateUploadFormData.forIntroVideo(
      videoFile: video,
      durationSeconds: 45,
    );

    expect(
      formData.fields.any(
        (e) => e.key == 'duration_seconds' && e.value == '45',
      ),
      isTrue,
    );
    final videoEntry = formData.files.singleWhere((e) => e.key == 'video');
    expect(videoEntry.value.filename, 'intro.mov');
    expect(videoEntry.value.contentType?.mimeType, 'video/quicktime');
  });

  test('mediaTypeForFile falls back to video/mp4 for unknown video extension', () {
    expect(
      CandidateUploadFormData.mediaTypeForFile('clip.jpg')?.mimeType,
      'image/jpeg',
    );
    expect(
      CandidateUploadFormData.mediaTypeForFile('clip.png')?.mimeType,
      'image/png',
    );
    expect(
      CandidateUploadFormData.mediaTypeForFile('doc.docx')?.mimeType,
      'application/vnd.openxmlformats-officedocument.wordprocessingml.document',
    );
    expect(
      CandidateUploadFormData.mediaTypeForFile('clip.mp4')?.mimeType,
      'video/mp4',
    );
    expect(
      CandidateUploadFormData.mediaTypeForFile(
        'clip.unknown',
        fallbackMime: 'video/mp4',
      )?.mimeType,
      'video/mp4',
    );
  });
}
