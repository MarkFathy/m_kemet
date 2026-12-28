import 'package:get_it/get_it.dart';
import 'package:m_kemet/core/services/cache_service.dart';
import 'package:m_kemet/features/bookmarks/data/datasources/bookmarks_local_data_source.dart';
import 'package:m_kemet/features/bookmarks/data/datasources/bookmarks_remote_data_source.dart';
import 'package:m_kemet/features/bookmarks/data/repositories/bookmarks_repository_impl.dart';
import 'package:m_kemet/features/bookmarks/domain/repositories/bookmarks_repository.dart';
import 'package:m_kemet/features/bookmarks/domain/usecases/bookmarks/get_bookmarks_usecase.dart';
import 'package:m_kemet/features/bookmarks/domain/usecases/bookmarks/toggle_bookmark_usecase.dart';
import 'package:m_kemet/features/bookmarks/presentation/saved/bloc/bookmarks_bloc.dart';
import 'package:m_kemet/features/bookmarks/presentation/saved/bloc/bookmarks_event.dart';
import 'package:m_kemet/features/candidate_search/data/datasources/candidate_search_remote_data_source.dart';
import 'package:m_kemet/features/candidate_search/data/repositories/candidate_search_repository_impl.dart';
import 'package:m_kemet/features/candidate_search/domain/repositories/candidate_search_repository.dart';
import 'package:m_kemet/features/candidate_search/domain/usecases/lookups/get_candidate_search_lookups_usecase.dart';
import 'package:m_kemet/features/candidate_search/domain/usecases/lookups/get_popular_professions_usecase.dart';
import 'package:m_kemet/features/candidate_search/domain/usecases/lookups/get_top_countries_usecase.dart';
import 'package:m_kemet/features/candidate_search/domain/usecases/search/filter_candidates_usecase.dart';
import 'package:m_kemet/features/candidate_search/domain/usecases/search/get_initial_candidates_usecase.dart';
import 'package:m_kemet/features/candidate_search/domain/usecases/search/search_candidates_usecase.dart';
import 'package:m_kemet/features/candidate_search/presentation/search/bloc/candidate_search_bloc.dart';
import 'package:m_kemet/features/company/data/datasources/candidate_local_data_source.dart';
import 'package:m_kemet/features/company/data/datasources/candidate_remote_data_source.dart';
import 'package:m_kemet/features/company/data/repositories/candidate_repository_impl.dart';
import 'package:m_kemet/features/company/domain/repositories/candidate_repository.dart';
import 'package:m_kemet/features/company/domain/usecases/candidate_detail/get_candidate_detail_usecase.dart';
import 'package:m_kemet/features/company/domain/usecases/candidate_detail/send_contact_request_usecase.dart';
import 'package:m_kemet/features/company/domain/usecases/requests/get_company_contact_requests_usecase.dart';
import 'package:m_kemet/features/company/presentation/candidate_detail/bloc/candidate_detail_bloc.dart';
import 'package:m_kemet/features/company/presentation/main/bloc/company_main_bloc.dart';
import 'package:m_kemet/features/company/presentation/requests/bloc/company_requests_bloc.dart';
import 'package:m_kemet/features/company/presentation/requests/bloc/company_requests_event.dart';
import 'package:m_kemet/shared/domain/entities/candidate_entity.dart';

CompanyRequestsBloc? _activeCompanyRequestsBloc;
BookmarksBloc? _activeBookmarksBloc;

/// Resets the shared [CompanyRequestsBloc] only if it was already instantiated.
///
/// Never calls `sl<CompanyRequestsBloc>()`, so logging out from a job-seeker
/// session or before visiting company screens will not lazily create it.
void resetCompanyRequestsSessionIfActive() {
  final bloc = _activeCompanyRequestsBloc;
  if (bloc == null) return;
  if (bloc.isClosed) {
    _activeCompanyRequestsBloc = null;
    return;
  }
  bloc.add(const CompanyRequestsEvent.sessionReset());
}

/// Resets the shared [BookmarksBloc] only if it was already instantiated.
void resetBookmarksSessionIfActive() {
  final bloc = _activeBookmarksBloc;
  if (bloc == null) return;
  if (bloc.isClosed) {
    _activeBookmarksBloc = null;
    return;
  }
  bloc.add(const BookmarksEvent.sessionReset());
}

void registerCompanyDependencies(GetIt sl) {
  sl
    // ─── Candidate Search & Filter Feature ────────────────────────────────
    ..registerLazySingleton<CandidateSearchRemoteDataSource>(
      () => CandidateSearchRemoteDataSourceImpl(sl()),
    )
    ..registerLazySingleton<CandidateSearchRepository>(
      () => CandidateSearchRepositoryImpl(
        remoteDataSource: sl(),
        currentLanguage: () =>
            (CacheStorage.read('app_language') as String?) ?? 'ar',
      ),
    )
    ..registerLazySingleton(() => GetInitialCandidatesUseCase(sl()))
    ..registerLazySingleton(() => SearchCandidatesUseCase(sl()))
    ..registerLazySingleton(() => FilterCandidatesUseCase(sl()))
    ..registerLazySingleton(() => GetTopCountriesUseCase(sl()))
    ..registerLazySingleton(() => GetPopularProfessionsUseCase(sl()))
    ..registerLazySingleton(() => GetCandidateSearchLookupsUseCase(sl()))
    ..registerFactory(
      () => CandidateSearchBloc(
        getInitialCandidatesUseCase: sl(),
        searchCandidatesUseCase: sl(),
        filterCandidatesUseCase: sl(),
        getCandidateSearchLookupsUseCase: sl(),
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
      () => CandidateRepositoryImpl(
        remoteDataSource: sl(),
        localDataSource: sl(),
      ),
    )
    ..registerLazySingleton(() => GetCandidateDetailUseCase(sl()))
    ..registerLazySingleton(() => SendContactRequestUseCase(sl()))
    ..registerLazySingleton(() => GetCompanyContactRequestsUseCase(sl()))
    ..registerFactoryParam<CompanyMainBloc, int, void>(
      (initialIndex, _) => CompanyMainBloc(initialIndex: initialIndex),
    )
    ..registerLazySingleton<CompanyRequestsBloc>(
      () {
        final bloc = CompanyRequestsBloc(
          getRequestsUseCase: sl(),
          internetConnectionService: sl(),
        );
        _activeCompanyRequestsBloc = bloc;
        return bloc;
      },
      dispose: (bloc) {
        if (identical(_activeCompanyRequestsBloc, bloc)) {
          _activeCompanyRequestsBloc = null;
        }
        return bloc.close();
      },
    )
    ..registerFactoryParam<CandidateDetailBloc, CandidateEntity, void>(
      (candidate, _) => CandidateDetailBloc(
        getCandidateDetailUseCase: sl(),
        sendContactRequestUseCase: sl(),
        getCompanyContactRequestsUseCase: sl(),
        candidateRepository: sl(),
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
    ..registerLazySingleton<BookmarksBloc>(
      () {
        final bloc = BookmarksBloc(
          getBookmarksUseCase: sl(),
          toggleBookmarkUseCase: sl(),
        );
        _activeBookmarksBloc = bloc;
        return bloc;
      },
      dispose: (bloc) {
        if (identical(_activeBookmarksBloc, bloc)) {
          _activeBookmarksBloc = null;
        }
        return bloc.close();
      },
    );
}
