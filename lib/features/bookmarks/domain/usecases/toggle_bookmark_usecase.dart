import 'package:fpdart/fpdart.dart';
import 'package:m_kemet/core/error/failure.dart';
import 'package:m_kemet/core/usecases/usecase.dart';
import 'package:m_kemet/features/bookmarks/domain/repositories/bookmarks_repository.dart';
import 'package:m_kemet/shared/domain/entities/candidate_entity.dart';

class ToggleBookmarkUseCase extends BaseUseCase<CandidateEntity, String> {
  final BookmarksRepository repository;

  ToggleBookmarkUseCase(this.repository);

  @override
  Future<Either<Failure, CandidateEntity>> call(String candidateId) async =>
      repository.toggleBookmark(candidateId);
}
