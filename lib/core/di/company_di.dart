import 'package:get_it/get_it.dart';
import 'package:m_kemet/features/bookmarks/data/datasources/bookmarks_local_data_source.dart';
import 'package:m_kemet/features/bookmarks/data/datasources/bookmarks_remote_data_source.dart';
import 'package:m_kemet/features/bookmarks/data/repositories/bookmarks_repository_impl.dart';
import 'package:m_kemet/features/bookmarks/domain/repositories/bookmarks_repository.dart';
import 'package:m_kemet/features/bookmarks/domain/usecases/get_bookmarks_usecase.dart';
import 'package:m_kemet/features/bookmarks/domain/usecases/toggle_bookmark_usecase.dart';
import 'package:m_kemet/features/bookmarks/presentation/bloc/bookmarks_bloc.dart';
import 'package:m_kemet/features/candidate_search/data/datasources/candidate_search_remote_data_source.dart';
import 'package:m_kemet/features/candidate_search/data/repositories/candidate_search_repository_impl.dart';
import 'package:m_kemet/features/candidate_search/domain/repositories/candidate_search_repository.dart';
import 'package:m_kemet/features/candidate_search/domain/usecases/filter_candidates_usecase.dart';
import 'package:m_kemet/features/candidate_search/domain/usecases/get_initial_candidates_usecase.dart';
import 'package:m_kemet/features/candidate_search/domain/usecases/get_popular_professions_usecase.dart';
import 'package:m_kemet/features/candidate_search/domain/usecases/get_top_countries_usecase.dart';
import 'package:m_kemet/features/candidate_search/domain/usecases/search_candidates_usecase.dart';
import 'package:m_kemet/features/candidate_search/presentation/bloc/candidate_search_bloc.dart';
import 'package:m_kemet/features/company/data/datasources/candidate_local_data_source.dart';
import 'package:m_kemet/features/company/data/datasources/candidate_remote_data_source.dart';
import 'package:m_kemet/features/company/data/repositories/candidate_repository_impl.dart';
import 'package:m_kemet/features/company/domain/repositories/candidate_repository.dart';
import 'package:m_kemet/features/company/domain/usecases/get_candidate_detail_usecase.dart';
import 'package:m_kemet/features/company/domain/usecases/get_company_contact_requests_usecase.dart';
import 'package:m_kemet/features/company/domain/usecases/send_contact_request_usecase.dart';
import 'package:m_kemet/features/company/presentation/bloc/candidate_detail_bloc.dart';
import 'package:m_kemet/features/company/presentation/bloc/company_requests_bloc.dart';
import 'package:m_kemet/shared/domain/entities/candidate_entity.dart';

void registerCompanyDependencies(GetIt sl) {
  sl
    // ─── Candidate Search & Filter Feature ────────────────────────────────
    ..registerLazySingleton<CandidateSearchRemoteDataSource>(
      () => CandidateSearchRemoteDataSourceImpl(sl()),
    )
    ..registerLazySingleton<CandidateSearchRepository>(
      () => CandidateSearchRepositoryImpl(remoteDataSource: sl()),
    )
    ..registerLazySingleton(() => GetInitialCandidatesUseCase(sl()))
    ..registerLazySingleton(() => SearchCandidatesUseCase(sl()))
    ..registerLazySingleton(() => FilterCandidatesUseCase(sl()))
    ..registerLazySingleton(() => GetTopCountriesUseCase(sl()))
    ..registerLazySingleton(() => GetPopularProfessionsUseCase(sl()))
    ..registerFactory(
      () => CandidateSearchBloc(
        getInitialCandidatesUseCase: sl(),
        searchCandidatesUseCase: sl(),
        filterCandidatesUseCase: sl(),
        getTopCountriesUseCase: sl(),
        getPopularProfessionsUseCase: sl(),
      ),
    )
    // ─── Employer Candidate Detail & Contact Feature ───────────────────────
    ..registerLazySingleton<CandidateLocalDataSource>(
      CandidateLocalDataSourceImpl.new,
    )
    ..registerLazySingleton<CandidateRemoteDataSource>(
      () => CandidateRemoteDataSourceImpl(sl()),
    )
    ..registerLazySingleton<CandidateRepository>(
      () => CandidateRepositoryImpl(remoteDataSource: sl()),
    )
    ..registerLazySingleton(() => GetCandidateDetailUseCase(sl()))
    ..registerLazySingleton(() => SendContactRequestUseCase(sl()))
    ..registerLazySingleton(() => GetCompanyContactRequestsUseCase(sl()))
    ..registerLazySingleton(() => CompanyRequestsBloc(getRequestsUseCase: sl()))
    ..registerFactoryParam<CandidateDetailBloc, CandidateEntity, void>(
      (candidate, _) => CandidateDetailBloc(
        getCandidateDetailUseCase: sl(),
        sendContactRequestUseCase: sl(),
        getCompanyContactRequestsUseCase: sl(),
        localDataSource: sl(),
        companyRequestsBloc: sl(),
        initialCandidate: candidate,
        initialIsBookmarked: sl<BookmarksBloc>().state.bookmarkedIds.contains(
          candidate.id,
        ),
      ),
    )
    // ─── Bookmarks Feature ──────────────────────────────────────────────────
    ..registerLazySingleton<BookmarksLocalDataSource>(
      BookmarksLocalDataSourceImpl.new,
    )
    ..registerLazySingleton<BookmarksRemoteDataSource>(
      () => BookmarksRemoteDataSourceImpl(sl()),
    )
    ..registerLazySingleton<BookmarksRepository>(
      () => BookmarksRepositoryImpl(
        remoteDataSource: sl(),
        localDataSource: sl(),
      ),
    )
    ..registerLazySingleton(() => GetBookmarksUseCase(sl()))
    ..registerLazySingleton(() => ToggleBookmarkUseCase(sl()))
    ..registerLazySingleton(
      () =>
          BookmarksBloc(getBookmarksUseCase: sl(), toggleBookmarkUseCase: sl()),
    );
}
