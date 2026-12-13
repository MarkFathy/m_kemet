import 'package:fpdart/fpdart.dart';
import 'package:m_kemet/src/core/error/failure.dart';
import 'package:m_kemet/src/features/job_seeker/domain/repositories/job_seeker_repository.dart';

class ApplyToCompanyUseCase {
  final JobSeekerRepository repository;

  ApplyToCompanyUseCase(this.repository);

  Future<Either<Failure, void>> call(int companyId, {String? notes}) =>
      repository.applyToCompany(companyId, notes: notes);
}
