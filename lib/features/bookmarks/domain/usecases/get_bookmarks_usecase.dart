import 'package:fpdart/fpdart.dart';
import 'package:m_kemet/core/error/failure.dart';
import 'package:m_kemet/core/usecases/usecase.dart';
import 'package:m_kemet/features/bookmarks/domain/repositories/bookmarks_repository.dart';
import 'package:m_kemet/shared/domain/entities/candidate_entity.dart';

class GetBookmarksUseCase extends BaseUseCase<List<CandidateEntity>, NoParams> {
  final BookmarksRepository repository;

  GetBookmarksUseCase(this.repository);

  @override
  Future<Either<Failure, List<CandidateEntity>>> call(NoParams params) async =>
      repository.getBookmarks();
}
