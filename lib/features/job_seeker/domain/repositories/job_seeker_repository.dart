import 'package:fpdart/fpdart.dart';
import 'package:m_kemet/core/network/request_cancellation.dart';
import 'package:m_kemet/features/job_seeker/domain/entities/companies/company_listing_entity.dart';
import 'package:m_kemet/features/job_seeker/domain/entities/companies/paginated_companies_entity.dart';
import 'package:m_kemet/features/job_seeker/domain/entities/contact_requests/contact_request_entity.dart';
import 'package:m_kemet/features/job_seeker/domain/entities/lookups/experience_level_entity.dart';
import 'package:m_kemet/features/job_seeker/domain/entities/lookups/job_seeker_lookups_entity.dart';
import 'package:m_kemet/features/job_seeker/domain/entities/lookups/qualification_entity.dart';
import 'package:m_kemet/features/job_seeker/domain/entities/profile/candidate_document_entity.dart';
import 'package:m_kemet/features/job_seeker/domain/entities/profile/candidate_profile_detail_entity.dart';
import 'package:m_kemet/features/job_seeker/domain/entities/profile/update_candidate_profile_params.dart';
import 'package:m_kemet/features/job_seeker/domain/entities/shared/job_seeker_failure.dart';
import 'package:m_kemet/features/job_seeker/domain/usecases/shared/job_seeker_usecase.dart';
import 'package:m_kemet/shared/domain/entities/country_entity.dart';
import 'package:m_kemet/shared/domain/entities/profession_entity.dart';

abstract interface class JobSeekerRepository {
  Future<Either<JobSeekerFailure, List<ProfessionEntity>>> getProfessions();

  Future<Either<JobSeekerFailure, List<ExperienceLevelEntity>>>
  getExperienceLevels();

  Future<Either<JobSeekerFailure, List<QualificationEntity>>>
  getQualifications();

  Future<Either<JobSeekerFailure, List<CountryEntity>>> getCountries();

  Future<Either<JobSeekerFailure, JobSeekerLookupsEntity>> getLookups();

  void invalidateLookupsCache();

  Future<Either<JobSeekerFailure, CandidateProfileDetailEntity>>
  getCandidateProfile({RequestCancellation? cancellation});

  Future<Either<JobSeekerFailure, CandidateProfileDetailEntity>>
  updateCandidateProfile(UpdateCandidateProfileParams params);

  Future<Either<JobSeekerFailure, List<ContactRequestEntity>>>
  getMyContactRequests();

  Future<Either<JobSeekerFailure, PaginatedCompaniesEntity>> getCompanies({
    int page = 1,
    int perPage = 10,
    RequestCancellation? cancellation,
  });

  Future<Either<JobSeekerFailure, CompanyListingEntity>> getCompanyDetail(
    int id, {
    RequestCancellation? cancellation,
  });

  Future<Either<JobSeekerFailure, void>> applyToCompany(
    int companyId, {
    String? notes,
  });

  Future<Either<JobSeekerFailure, CandidateDocumentEntity>> uploadDocument({
    required String documentType,
    required String filePath,
    UploadProgressCallback? onProgress,
    RequestCancellation? cancellation,
  });

  Future<Either<JobSeekerFailure, CandidateDocumentEntity>> uploadIntroVideo({
    required String filePath,
    int? durationSeconds,
    UploadProgressCallback? onProgress,
    RequestCancellation? cancellation,
  });
}
