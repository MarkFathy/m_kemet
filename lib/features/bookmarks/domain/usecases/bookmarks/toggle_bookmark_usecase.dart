import 'package:fpdart/fpdart.dart';
import 'package:m_kemet/core/network/request_cancellation.dart';
import 'package:m_kemet/features/bookmarks/domain/entities/shared/bookmarks_failure.dart';
import 'package:m_kemet/features/bookmarks/domain/repositories/bookmarks_repository.dart';
import 'package:m_kemet/shared/domain/entities/candidate_entity.dart';

class ToggleBookmarkUseCase {
  final BookmarksRepository repository;

  const ToggleBookmarkUseCase(this.repository);

  Future<Either<BookmarksFailure, CandidateEntity>> call(
    String candidateId, {
    RequestCancellation? cancellation,
  }) => repository.toggleBookmark(candidateId, cancellation: cancellation);
}
