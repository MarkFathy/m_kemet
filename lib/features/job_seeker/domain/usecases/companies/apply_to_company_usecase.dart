import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:m_kemet/features/job_seeker/domain/entities/shared/job_seeker_failure.dart';
import 'package:m_kemet/features/job_seeker/domain/repositories/job_seeker_repository.dart';
import 'package:m_kemet/features/job_seeker/domain/usecases/shared/job_seeker_usecase.dart';

part 'apply_to_company_usecase.freezed.dart';

@freezed
abstract class ApplyToCompanyParams with _$ApplyToCompanyParams {
  const factory ApplyToCompanyParams({
    required int companyId,
    String? notes,
  }) = _ApplyToCompanyParams;
}

class ApplyToCompanyUseCase
    implements JobSeekerUseCase<void, ApplyToCompanyParams> {
  final JobSeekerRepository repository;

  const ApplyToCompanyUseCase(this.repository);

  @override
  Future<Either<JobSeekerFailure, void>> call(ApplyToCompanyParams params) =>
      repository.applyToCompany(params.companyId, notes: params.notes);
}
