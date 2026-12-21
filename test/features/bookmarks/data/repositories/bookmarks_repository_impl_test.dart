import 'package:flutter_test/flutter_test.dart';
import 'package:m_kemet/core/error/exceptions.dart';
import 'package:m_kemet/core/error/failure.dart';
import 'package:m_kemet/features/bookmarks/data/datasources/bookmarks_local_data_source.dart';
import 'package:m_kemet/features/bookmarks/data/datasources/bookmarks_remote_data_source.dart';
import 'package:m_kemet/features/bookmarks/data/repositories/bookmarks_repository_impl.dart';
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
    profession: 'Electrician',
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
    test('getBookmarks saves remote list locally and returns Right', () async {
      when(() => remote.getBookmarks()).thenAnswer((_) async => [candidate]);
      when(() => local.saveBookmarks([candidate])).thenAnswer((_) async {});

      final result = await repo.getBookmarks();

      expect(result.isRight(), isTrue);
      expect(result.getOrElse((_) => []), [candidate]);
      verify(() => local.saveBookmarks([candidate])).called(1);
    });

    test('getBookmarks falls back to local cache when remote throws and cache non-empty', () async {
      when(() => remote.getBookmarks())
          .thenThrow(const ServerException(500, 'Down', null));
      when(() => local.getBookmarks()).thenAnswer((_) async => [candidate]);

      final result = await repo.getBookmarks();

      expect(result.isRight(), isTrue);
      expect(result.getOrElse((_) => []), [candidate]);
    });

    test('getBookmarks returns Left(ServerFailure) when remote fails and local cache empty', () async {
      when(() => remote.getBookmarks())
          .thenThrow(const ServerException(500, 'Down', null));
      when(() => local.getBookmarks()).thenAnswer((_) async => []);

      final result = await repo.getBookmarks();

      expect(result.isLeft(), isTrue);
      result.fold(
        (f) => expect(f, isA<ServerFailure>()),
        (_) => fail('Expected Left'),
      );
    });

    test('toggleBookmark updates remote and local cache', () async {
      when(() => remote.toggleBookmark('1')).thenAnswer((_) async => candidate);
      when(() => local.toggleBookmark('1')).thenAnswer((_) async => candidate);

      final result = await repo.toggleBookmark('1');

      expect(result.isRight(), isTrue);
      verify(() => local.toggleBookmark('1')).called(1);
    });
  });
}
