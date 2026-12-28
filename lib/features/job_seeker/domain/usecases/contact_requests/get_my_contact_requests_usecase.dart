import 'package:fpdart/fpdart.dart';
import 'package:m_kemet/features/job_seeker/domain/entities/contact_requests/contact_request_entity.dart';
import 'package:m_kemet/features/job_seeker/domain/entities/shared/job_seeker_failure.dart';
import 'package:m_kemet/features/job_seeker/domain/repositories/job_seeker_repository.dart';
import 'package:m_kemet/features/job_seeker/domain/usecases/shared/job_seeker_usecase.dart';

class GetMyContactRequestsUseCase
    implements JobSeekerNoParamsUseCase<List<ContactRequestEntity>> {
  final JobSeekerRepository repository;

  const GetMyContactRequestsUseCase(this.repository);

  @override
  Future<Either<JobSeekerFailure, List<ContactRequestEntity>>> call() =>
      repository.getMyContactRequests();
}
