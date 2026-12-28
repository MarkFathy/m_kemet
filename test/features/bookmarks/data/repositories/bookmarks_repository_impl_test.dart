import 'package:flutter_test/flutter_test.dart';
import 'package:m_kemet/core/error/exceptions.dart';
import 'package:m_kemet/core/network/request_cancellation.dart';
import 'package:m_kemet/features/bookmarks/data/datasources/bookmarks_local_data_source.dart';
import 'package:m_kemet/features/bookmarks/data/datasources/bookmarks_remote_data_source.dart';
import 'package:m_kemet/features/bookmarks/data/repositories/bookmarks_repository_impl.dart';
import 'package:m_kemet/features/bookmarks/domain/entities/shared/bookmarks_failure.dart';
import 'package:m_kemet/shared/domain/entities/candidate_entity.dart';
import 'package:mocktail/mocktail.dart';

class _MockRemote extends Mock implements BookmarksRemoteDataSource {}

class _MockLocal extends Mock implements BookmarksLocalDataSource {}

void main() {
  late _MockRemote remote;
  late _MockLocal local;
  late BookmarksRepositoryImpl repo;

  const candidate = CandidateEntity(
    id: '1',
    name: 'Ali',
    profession: 'Driver',
    isSaved: true,
  );

  setUp(() {
    remote = _MockRemote();
    local = _MockLocal();
    repo = BookmarksRepositoryImpl(
      remoteDataSource: remote,
      localDataSource: local,
    );
  });

  group('BookmarksRepositoryImpl', () {
    test('saves remote bookmarks locally and falls back on error', () async {
      when(
        () => remote.getBookmarks(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => const [candidate]);
      when(() => local.saveBookmarks(const [candidate]))
          .thenAnswer((_) async {});

      final ok = await repo.getBookmarks();
      expect(ok.getOrElse((_) => []), [candidate]);

      when(
        () => remote.getBookmarks(cancelToken: any(named: 'cancelToken')),
      ).thenThrow(const ServerException(500, 'offline', null));
      when(() => local.getBookmarks())
          .thenAnswer((_) async => const [candidate]);

      final fallback = await repo.getBookmarks();
      expect(fallback.getOrElse((_) => []), [candidate]);
    });

    test('returns CancelledBookmarksFailure when pre-cancelled', () async {
      final cancellation = RequestCancellation()..cancel();
      final res = await repo.getBookmarks(cancellation: cancellation);
      res.fold(
        (f) => expect(f, isA<CancelledBookmarksFailure>()),
        (_) => fail('Expected Left'),
      );
    });

    test('toggleBookmark caches full returned candidate and removes when unsaved', () async {
      final realLocal = BookmarksLocalDataSourceImpl();
      final realRepo = BookmarksRepositoryImpl(
        remoteDataSource: remote,
        localDataSource: realLocal,
      );

      when(
        () => remote.toggleBookmark(
          '1',
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => candidate);

      final savedRes = await realRepo.toggleBookmark('1');
      expect(savedRes.isRight(), isTrue);
      final afterSave = await realLocal.getBookmarks();
      expect(afterSave, hasLength(1));
      expect(afterSave.first.name, 'Ali');
      expect(afterSave.first.profession, 'Driver');

      when(
        () => remote.toggleBookmark(
          '1',
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => candidate.copyWith(isSaved: false));

      final removedRes = await realRepo.toggleBookmark('1');
      expect(removedRes.isRight(), isTrue);
      expect(await realLocal.getBookmarks(), isEmpty);
    });
  });
}
