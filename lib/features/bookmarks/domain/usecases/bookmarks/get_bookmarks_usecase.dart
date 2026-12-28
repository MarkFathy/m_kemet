import 'package:fpdart/fpdart.dart';
import 'package:m_kemet/core/network/request_cancellation.dart';
import 'package:m_kemet/features/bookmarks/domain/entities/shared/bookmarks_failure.dart';
import 'package:m_kemet/features/bookmarks/domain/repositories/bookmarks_repository.dart';
import 'package:m_kemet/shared/domain/entities/candidate_entity.dart';

class GetBookmarksUseCase {
  final BookmarksRepository repository;

  const GetBookmarksUseCase(this.repository);

  Future<Either<BookmarksFailure, List<CandidateEntity>>> call({
    RequestCancellation? cancellation,
  }) => repository.getBookmarks(cancellation: cancellation);
}
