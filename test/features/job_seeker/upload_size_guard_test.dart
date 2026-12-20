import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:m_kemet/src/core/services/media_compression_service.dart';
import 'package:m_kemet/src/features/job_seeker/data/datasources/job_seeker_remote_data_source.dart';
import 'package:m_kemet/src/features/job_seeker/data/repositories/job_seeker_repository_impl.dart';
import 'package:mocktail/mocktail.dart';

class _MockRemote extends Mock implements JobSeekerRemoteDataSource {}

class _MockCompression extends Mock implements MediaCompressionService {}

/// Sparse file of [size] bytes: `stat` reports the size without writing it.
Future<File> _sparseFile(Directory dir, String name, int size) async {
  final file = File('${dir.path}/$name');
  final raf = await file.open(mode: FileMode.write);
  await raf.truncate(size);
  await raf.close();
  return file;
}

void main() {
  late Directory tempDir;
  late _MockRemote remote;
  late JobSeekerRepositoryImpl repository;

  setUp(() async {
    tempDir = await Directory.systemTemp.createTemp('m_kemet_upload_test');
    remote = _MockRemote();
    repository = JobSeekerRepositoryImpl(
      remoteDataSource: remote,
      mediaCompressionService: _MockCompression(),
    );
  });

  tearDown(() async {
    if (tempDir.existsSync()) await tempDir.delete(recursive: true);
  });

  test('document upload rejects files over 25 MB before any network call', () async {
    final file = await _sparseFile(tempDir, 'big.jpg', 25 * 1024 * 1024 + 1);

    final result = await repository.uploadDocument(
      documentType: 'passport',
      file: file,
    );

    expect(result.isLeft(), isTrue);
    result.fold(
      (failure) {
        expect(failure.serverException.statusCode, 400);
        expect(failure.serverException.message, contains('25 MB'));
      },
      (_) => fail('expected a Left'),
    );
    verifyZeroInteractions(remote);
  });

  test('intro video upload rejects files over 100 MB before any network call', () async {
    final file = await _sparseFile(tempDir, 'big.mp4', 100 * 1024 * 1024 + 1);

    final result = await repository.uploadIntroVideo(videoFile: file);

    expect(result.isLeft(), isTrue);
    result.fold(
      (failure) {
        expect(failure.serverException.statusCode, 400);
        expect(failure.serverException.message, contains('100 MB'));
      },
      (_) => fail('expected a Left'),
    );
    verifyZeroInteractions(remote);
  });

  test('uploadDocument returns Left(ServerFailure) when file does not exist', () async {
    final missing = File('${tempDir.path}/does_not_exist.jpg');

    final result = await repository.uploadDocument(
      documentType: 'passport',
      file: missing,
    );

    expect(result.isLeft(), isTrue);
    verifyZeroInteractions(remote);
  });
}
