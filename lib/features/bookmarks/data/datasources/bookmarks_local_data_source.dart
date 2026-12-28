import 'package:m_kemet/shared/domain/entities/candidate_entity.dart';

abstract class BookmarksLocalDataSource {
  Future<List<CandidateEntity>> getBookmarks();
  Future<void> saveBookmarks(List<CandidateEntity> bookmarks);
  Future<void> upsertOrRemoveBookmark(CandidateEntity candidate);
  Future<CandidateEntity> toggleBookmark(String candidateId);
  Future<void> clearAll();
}

class BookmarksLocalDataSourceImpl implements BookmarksLocalDataSource {
  final List<CandidateEntity> _saved = [];

  @override
  Future<void> clearAll() async {
    _saved.clear();
  }

  @override
  Future<List<CandidateEntity>> getBookmarks() async =>
      List.unmodifiable(_saved);

  @override
  Future<void> saveBookmarks(List<CandidateEntity> bookmarks) async {
    _saved
      ..clear()
      ..addAll(bookmarks);
  }

  @override
  Future<void> upsertOrRemoveBookmark(CandidateEntity candidate) async {
    final index = _saved.indexWhere((c) => c.id == candidate.id);
    if (!candidate.isSaved) {
      if (index >= 0) _saved.removeAt(index);
      return;
    }
    if (index >= 0) {
      _saved[index] = candidate;
    } else {
      _saved.add(candidate);
    }
  }

  @override
  Future<CandidateEntity> toggleBookmark(String candidateId) async {
    final index = _saved.indexWhere((c) => c.id == candidateId);
    if (index >= 0) {
      final removed = _saved.removeAt(index);
      return removed.copyWith(isSaved: false);
    }
    final newModel = CandidateEntity(
      id: candidateId,
      name: '',
      profession: '',
      isSaved: true,
    );
    _saved.add(newModel);
    return newModel;
  }
}
