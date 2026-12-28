import 'package:fpdart/fpdart.dart';
import 'package:m_kemet/features/job_seeker/domain/entities/shared/job_seeker_failure.dart';

/// Normalized upload progress callback (`0.0` to `1.0`).
typedef UploadProgressCallback = void Function(double progress);

abstract interface class JobSeekerUseCase<T, Params> {
  Future<Either<JobSeekerFailure, T>> call(Params params);
}

abstract interface class JobSeekerNoParamsUseCase<T> {
  Future<Either<JobSeekerFailure, T>> call();
}
