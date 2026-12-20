import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:m_kemet/src/core/error/exceptions.dart';
import 'package:m_kemet/src/core/error/failure.dart';
import 'package:m_kemet/src/features/bookmarks/domain/repositories/bookmarks_repository.dart';
import 'package:m_kemet/src/features/bookmarks/domain/usecases/get_bookmarks_usecase.dart';
import 'package:m_kemet/src/features/bookmarks/domain/usecases/toggle_bookmark_usecase.dart';
import 'package:m_kemet/src/features/bookmarks/presentation/bloc/bookmarks_bloc.dart';
import 'package:m_kemet/src/features/bookmarks/presentation/bloc/bookmarks_event.dart';
import 'package:m_kemet/src/features/company/domain/entities/candidate_entity.dart';

class _FakeBookmarksRepository implements BookmarksRepository {
  _FakeBookmarksRepository(this.onToggle);

  final Future<Either<Failure, CandidateEntity>> Function(String id) onToggle;

  @override
  Future<Either<Failure, List<CandidateEntity>>> getBookmarks() async =>
      const Right([]);

  @override
  Future<Either<Failure, CandidateEntity>> toggleBookmark(String candidateId) =>
      onToggle(candidateId);
}

void main() {
  setUpAll(() async {
    await S.load(const Locale('en'));
  });

  const candidateA = CandidateEntity(id: '1', name: 'A', profession: 'Dev');
  const candidateB = CandidateEntity(id: '2', name: 'B', profession: 'QA');

  BookmarksBloc buildBloc(
    Future<Either<Failure, CandidateEntity>> Function(String id) onToggle,
  ) {
    final repo = _FakeBookmarksRepository(onToggle);
    return BookmarksBloc(
      getBookmarksUseCase: GetBookmarksUseCase(repo),
      toggleBookmarkUseCase: ToggleBookmarkUseCase(repo),
    );
  }

  test(
    'toggling two different candidates concurrently invokes API for both',
    () async {
      final calledIds = <String>[];
      final completerA = Completer<Either<Failure, CandidateEntity>>();
      final completerB = Completer<Either<Failure, CandidateEntity>>();

      final bloc = buildBloc((id) {
        calledIds.add(id);
        return id == '1' ? completerA.future : completerB.future;
      })
        ..add(const BookmarksToggleRequested(candidateA))
        ..add(const BookmarksToggleRequested(candidateB));
      await Future<void>.delayed(Duration.zero);

      expect(calledIds, ['1', '2']);
      completerA.complete(Right(candidateA.copyWith(isSaved: true)));
      completerB.complete(Right(candidateB.copyWith(isSaved: true)));
      await Future<void>.delayed(Duration.zero);

      expect(bloc.state.bookmarkedIds, {'1', '2'});
      await bloc.close();
    },
  );

  test(
    'toggling the same candidate twice while in flight ignores the duplicate',
    () async {
      var calls = 0;
      final completer = Completer<Either<Failure, CandidateEntity>>();
      final bloc = buildBloc((_) {
        calls++;
        return completer.future;
      })
        ..add(const BookmarksToggleRequested(candidateA))
        ..add(const BookmarksToggleRequested(candidateA));
      await Future<void>.delayed(Duration.zero);

      expect(calls, 1);
      completer.complete(Right(candidateA.copyWith(isSaved: true)));
      await Future<void>.delayed(Duration.zero);
      await bloc.close();
    },
  );

  test('reverts optimistic bookmark and emits errorMessage on failure', () async {
    final bloc = buildBloc(
      (_) async => const Left(
        ServerFailure(ServerException(500, 'Boom', null)),
      ),
    )..add(const BookmarksToggleRequested(candidateA));
    await Future<void>.delayed(Duration.zero);

    expect(bloc.state.bookmarkedIds, isEmpty);
    expect(bloc.state.errorMessage, 'Boom');
    await bloc.close();
  });

  test(
    'uses confirmedCandidate.isSaved for successMessage when server disagrees',
    () async {
      final bloc = buildBloc(
        (_) async => Right(candidateA.copyWith(isSaved: false)),
      )..add(const BookmarksToggleRequested(candidateA));
      await Future<void>.delayed(Duration.zero);

      expect(bloc.state.bookmarkedIds, isEmpty);
      expect(bloc.state.successMessage, S.current.bookmarkRemovedSuccess);
      await bloc.close();
    },
  );
}
