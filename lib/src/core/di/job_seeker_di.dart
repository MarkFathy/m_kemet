import 'package:get_it/get_it.dart';
import 'package:m_kemet/src/features/job_seeker/data/datasources/job_seeker_remote_data_source.dart';
import 'package:m_kemet/src/features/job_seeker/data/repositories/job_seeker_repository_impl.dart';
import 'package:m_kemet/src/features/job_seeker/domain/entities/company_listing_entity.dart';
import 'package:m_kemet/src/features/job_seeker/domain/repositories/job_seeker_repository.dart';
import 'package:m_kemet/src/features/job_seeker/domain/usecases/apply_to_company_usecase.dart';
import 'package:m_kemet/src/features/job_seeker/domain/usecases/get_candidate_profile_usecase.dart';
import 'package:m_kemet/src/features/job_seeker/domain/usecases/get_companies_usecase.dart';
import 'package:m_kemet/src/features/job_seeker/domain/usecases/get_company_detail_usecase.dart';
import 'package:m_kemet/src/features/job_seeker/domain/usecases/get_job_seeker_lookups_usecase.dart';
import 'package:m_kemet/src/features/job_seeker/domain/usecases/get_my_contact_requests_usecase.dart';
import 'package:m_kemet/src/features/job_seeker/domain/usecases/update_candidate_profile_usecase.dart';
import 'package:m_kemet/src/features/job_seeker/domain/usecases/upload_candidate_document_usecase.dart';
import 'package:m_kemet/src/features/job_seeker/domain/usecases/upload_candidate_video_usecase.dart';
import 'package:m_kemet/src/features/job_seeker/presentation/bloc/companies_bloc.dart';
import 'package:m_kemet/src/features/job_seeker/presentation/bloc/company_detail_bloc.dart';
import 'package:m_kemet/src/features/job_seeker/presentation/bloc/job_seeker_profile_bloc.dart';

void registerJobSeekerDependencies(GetIt sl) {
  sl
    // ─── Job Seeker Profile Feature ────────────────────────────────────────
    ..registerLazySingleton<JobSeekerRemoteDataSource>(
      () => JobSeekerRemoteDataSourceImpl(sl()),
    )
    ..registerLazySingleton<JobSeekerRepository>(
      () => JobSeekerRepositoryImpl(
        remoteDataSource: sl(),
        mediaCompressionService: sl(),
      ),
    )
    ..registerLazySingleton(() => GetJobSeekerLookupsUseCase(sl()))
    ..registerLazySingleton(() => GetCandidateProfileUseCase(sl()))
    ..registerLazySingleton(() => UpdateCandidateProfileUseCase(sl()))
    ..registerLazySingleton(() => UploadCandidateDocumentUseCase(sl()))
    ..registerLazySingleton(() => UploadCandidateVideoUseCase(sl()))
    ..registerLazySingleton(() => GetMyContactRequestsUseCase(sl()))
    ..registerLazySingleton(() => GetCompaniesUseCase(sl()))
    ..registerLazySingleton(() => GetCompanyDetailUseCase(sl()))
    ..registerLazySingleton(() => ApplyToCompanyUseCase(sl()))
    ..registerFactory(() => CompaniesBloc(getCompaniesUseCase: sl()))
    ..registerFactoryParam<CompanyDetailBloc, int, CompanyListingEntity?>(
      (companyId, initialCompany) => CompanyDetailBloc(
        getCompanyDetailUseCase: sl(),
        getCandidateProfileUseCase: sl(),
        applyToCompanyUseCase: sl(),
        companyId: companyId,
        initialCompany: initialCompany,
      ),
    )
    ..registerFactory(
      () => JobSeekerProfileBloc(
        getJobSeekerLookupsUseCase: sl(),
        getCandidateProfileUseCase: sl(),
        updateCandidateProfileUseCase: sl(),
        uploadCandidateDocumentUseCase: sl(),
        uploadCandidateVideoUseCase: sl(),
      ),
    );
}
