import 'package:fpdart/fpdart.dart';
import 'package:m_kemet/core/error/failure.dart';
import 'package:m_kemet/features/auth/domain/entities/terms/term_entity.dart';
import 'package:m_kemet/features/auth/domain/repositories/auth_repository.dart';

class GetTermsUseCase {
  final AuthRepository repository;

  GetTermsUseCase(this.repository);

  Future<Either<Failure, List<TermEntity>>> call() => repository.fetchTerms();
}
