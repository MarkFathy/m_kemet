import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:m_kemet/features/job_seeker/data/datasources/job_seeker_remote_data_source.dart';
import 'package:m_kemet/features/job_seeker/data/repositories/job_seeker_repository_impl.dart';
import 'package:m_kemet/features/job_seeker/data/services/media_compression_service.dart';
import 'package:m_kemet/features/job_seeker/domain/entities/shared/job_seeker_failure.dart';
import 'package:mocktail/mocktail.dart';

class _MockRemote extends Mock implements JobSeekerRemoteDataSource {}

class _MockCompression extends Mock implements MediaCompressionService {}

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

  test('document upload rejects files over 25 MB with typed FileTooLarge failure', () async {
    final file = await _sparseFile(tempDir, 'big.jpg', 25 * 1024 * 1024 + 1);

    final result = await repository.uploadDocument(
      documentType: 'passport',
      filePath: file.path,
    );

    result.fold(
      (failure) => expect(failure, const JobSeekerFailure.fileTooLarge(maxMb: 25)),
      (_) => fail('expected a Left'),
    );
    verifyZeroInteractions(remote);
  });

  test('intro video upload rejects files over 100 MB with typed VideoTooLarge failure', () async {
    final file = await _sparseFile(tempDir, 'big.mp4', 100 * 1024 * 1024 + 1);

    final result = await repository.uploadIntroVideo(filePath: file.path);

    result.fold(
      (failure) => expect(failure, const JobSeekerFailure.videoTooLarge(maxMb: 100)),
      (_) => fail('expected a Left'),
    );
    verifyZeroInteractions(remote);
  });

  test('uploadDocument returns FileReadFailed when file does not exist', () async {
    final missing = '${tempDir.path}/does_not_exist.jpg';

    final result = await repository.uploadDocument(
      documentType: 'passport',
      filePath: missing,
    );

    result.fold(
      (failure) => expect(failure, const JobSeekerFailure.fileReadFailed()),
      (_) => fail('expected a Left'),
    );
    verifyZeroInteractions(remote);
  });
}
