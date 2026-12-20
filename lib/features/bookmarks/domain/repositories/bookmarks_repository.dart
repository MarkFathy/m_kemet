import 'package:fpdart/fpdart.dart';
import 'package:m_kemet/core/error/failure.dart';
import 'package:m_kemet/shared/domain/entities/candidate_entity.dart';

abstract class BookmarksRepository {
  Future<Either<Failure, List<CandidateEntity>>> getBookmarks();
  Future<Either<Failure, CandidateEntity>> toggleBookmark(String candidateId);
}
