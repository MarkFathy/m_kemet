import 'package:fpdart/fpdart.dart';
import 'package:m_kemet/core/network/request_cancellation.dart';
import 'package:m_kemet/features/bookmarks/domain/entities/shared/bookmarks_failure.dart';
import 'package:m_kemet/shared/domain/entities/candidate_entity.dart';

abstract interface class BookmarksRepository {
  Future<Either<BookmarksFailure, List<CandidateEntity>>> getBookmarks({
    RequestCancellation? cancellation,
  });

  Future<Either<BookmarksFailure, CandidateEntity>> toggleBookmark(
    String candidateId, {
    RequestCancellation? cancellation,
  });
}
