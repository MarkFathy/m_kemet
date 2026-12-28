import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:m_kemet/core/di/service_locator.dart';
import 'package:m_kemet/core/network/api_endpoints.dart';
import 'package:m_kemet/core/network/dio_client.dart';
import 'package:m_kemet/core/theme/app_theme.dart';
import 'package:m_kemet/features/bookmarks/presentation/saved/bloc/bookmarks_bloc.dart';
import 'package:m_kemet/features/bookmarks/presentation/saved/bloc/bookmarks_event.dart';
import 'package:m_kemet/features/bookmarks/presentation/saved/bloc/bookmarks_state.dart';
import 'package:m_kemet/features/candidate_search/data/datasources/candidate_search_remote_data_source.dart';
import 'package:m_kemet/features/candidate_search/data/models/search/candidate_search_filter_model.dart';
import 'package:m_kemet/features/candidate_search/domain/entities/lookups/candidate_search_lookups_entity.dart';
import 'package:m_kemet/features/candidate_search/domain/entities/search/candidate_search_filter_entity.dart';
import 'package:m_kemet/features/candidate_search/domain/entities/search/paginated_candidates_entity.dart';
import 'package:m_kemet/features/candidate_search/domain/entities/shared/candidate_search_failure.dart';
import 'package:m_kemet/features/candidate_search/domain/usecases/lookups/get_candidate_search_lookups_usecase.dart';
import 'package:m_kemet/features/candidate_search/domain/usecases/search/filter_candidates_usecase.dart';
import 'package:m_kemet/features/candidate_search/domain/usecases/search/get_initial_candidates_usecase.dart';
import 'package:m_kemet/features/candidate_search/domain/usecases/search/search_candidates_usecase.dart';
import 'package:m_kemet/features/candidate_search/presentation/filters/candidate_filter_bottom_sheet.dart';
import 'package:m_kemet/features/candidate_search/presentation/search/bloc/candidate_search_bloc.dart';
import 'package:m_kemet/features/candidate_search/presentation/search/bloc/candidate_search_event.dart';
import 'package:m_kemet/features/candidate_search/presentation/search/bloc/candidate_search_state.dart';
import 'package:m_kemet/features/candidate_search/presentation/search/candidate_search_tab.dart';
import 'package:m_kemet/features/candidate_search/presentation/search/widgets/candidate_active_filters_bar.dart';
import 'package:m_kemet/features/notifications/presentation/notifications/bloc/notifications_bloc.dart';
import 'package:m_kemet/features/notifications/presentation/notifications/bloc/notifications_event.dart';
import 'package:m_kemet/features/notifications/presentation/notifications/bloc/notifications_state.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:m_kemet/shared/domain/entities/candidate_entity.dart';
import 'package:m_kemet/shared/domain/entities/country_entity.dart';
import 'package:m_kemet/shared/domain/entities/profession_entity.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';

class _MockDioClient extends Mock implements DioClient {}

class _MockDio extends Mock implements Dio {}

class _MockGetInitial extends Mock implements GetInitialCandidatesUseCase {}

class _MockSearch extends Mock implements SearchCandidatesUseCase {}

class _MockFilter extends Mock implements FilterCandidatesUseCase {}

class _MockGetLookups extends Mock implements GetCandidateSearchLookupsUseCase {}

class _MockCandidateSearchBloc
    extends MockBloc<CandidateSearchEvent, CandidateSearchState>
    implements CandidateSearchBloc {}

class _MockBookmarksBloc extends MockBloc<BookmarksEvent, BookmarksState>
    implements BookmarksBloc {}

class _MockNotificationsBloc
    extends MockBloc<NotificationsEvent, NotificationsState>
    implements NotificationsBloc {}

Response<dynamic> _response(String path, Object? data) => Response<dynamic>(
  requestOptions: RequestOptions(path: path),
  statusCode: 200,
  data: data,
);

DioException _notFound(String path) => DioException(
  requestOptions: RequestOptions(path: path),
  response: Response<dynamic>(
    requestOptions: RequestOptions(path: path),
    statusCode: 404,
  ),
  type: DioExceptionType.badResponse,
);

Map<String, dynamic> _candidateJson(int id) => {
  'id': id,
  'name': 'Candidate $id',
  'profession_title': 'Engineer',
};

void main() {
  setUpAll(() {
    registerFallbackValue(const GetInitialCandidatesParams());
    registerFallbackValue(const SearchCandidatesParams(query: ''));
    registerFallbackValue(
      const FilterCandidatesParams(filter: CandidateSearchFilterEntity()),
    );
    registerFallbackValue(const CandidateSearchEvent.fetchRequested());
  });

  group('CandidateSearchRemoteDataSourceImpl characterization', () {
    late _MockDioClient dioClient;
    late _MockDio dio;
    late CandidateSearchRemoteDataSourceImpl dataSource;

    setUp(() {
      dioClient = _MockDioClient();
      dio = _MockDio();
      when(() => dioClient.dio).thenReturn(dio);
      dataSource = CandidateSearchRemoteDataSourceImpl(dioClient);
    });

    test('parses data List, nested data.data List, candidates List, and top-level List', () async {
      when(
        () => dio.get<dynamic>(
          ApiEndpoints.jobSeekers,
          queryParameters: any(named: 'queryParameters'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (_) async => _response(ApiEndpoints.jobSeekers, {
          'data': [_candidateJson(1)],
          'links': {'next': 'https://api.example.com?page=2'},
          'meta': {'current_page': 1, 'last_page': 3, 'total': 25},
        }),
      );
      final dataList = await dataSource.getInitialCandidates();
      expect(dataList.candidates.map((c) => c.id), ['1']);
      expect(dataList.currentPage, 1);
      expect(dataList.lastPage, 3);
      expect(dataList.total, 25);
      expect(dataList.hasMore, isTrue);

      when(
        () => dio.get<dynamic>(
          ApiEndpoints.jobSeekers,
          queryParameters: any(named: 'queryParameters'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (_) async => _response(ApiEndpoints.jobSeekers, {
          'data': {
            'data': [_candidateJson(2)],
            'current_page': 2,
            'last_page': 2,
            'total': 12,
          },
        }),
      );
      final nested = await dataSource.getInitialCandidates(page: 2);
      expect(nested.candidates.map((c) => c.id), ['2']);
      expect(nested.currentPage, 2);
      expect(nested.hasMore, isFalse);

      when(
        () => dio.get<dynamic>(
          ApiEndpoints.jobSeekers,
          queryParameters: any(named: 'queryParameters'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (_) async => _response(ApiEndpoints.jobSeekers, {
          'candidates': [_candidateJson(3)],
          'next_page_url': 'https://api.example.com?page=2',
        }),
      );
      final candidatesList = await dataSource.getInitialCandidates();
      expect(candidatesList.candidates.map((c) => c.id), ['3']);
      expect(candidatesList.hasMore, isTrue);

      when(
        () => dio.get<dynamic>(
          ApiEndpoints.jobSeekers,
          queryParameters: any(named: 'queryParameters'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (_) async => _response(ApiEndpoints.jobSeekers, [_candidateJson(4)]),
      );
      final topLevel = await dataSource.getInitialCandidates(perPage: 1);
      expect(topLevel.candidates.map((c) => c.id), ['4']);
      expect(topLevel.hasMore, isTrue);
    });

    test('searchCandidates delegates empty query and falls back on 404', () async {
      when(
        () => dio.get<dynamic>(
          ApiEndpoints.jobSeekers,
          queryParameters: any(named: 'queryParameters'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (_) async => _response(ApiEndpoints.jobSeekers, [_candidateJson(10)]),
      );
      final emptyRes = await dataSource.searchCandidates('   ');
      expect(emptyRes.candidates.first.id, '10');
      verify(
        () => dio.get<dynamic>(
          ApiEndpoints.jobSeekers,
          queryParameters: {'page': 1, 'per_page': 10},
          cancelToken: any(named: 'cancelToken'),
        ),
      ).called(1);

      when(
        () => dio.get<dynamic>(
          ApiEndpoints.jobSeekersSearch,
          queryParameters: any(named: 'queryParameters'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenThrow(_notFound(ApiEndpoints.jobSeekersSearch));

      final fallbackRes = await dataSource.searchCandidates('dev');
      expect(fallbackRes.candidates.first.id, '10');
      verify(
        () => dio.get<dynamic>(
          ApiEndpoints.jobSeekersSearch,
          queryParameters: {
            'keyword': 'dev',
            'search': 'dev',
            'q': 'dev',
            'page': 1,
            'per_page': 10,
          },
          cancelToken: any(named: 'cancelToken'),
        ),
      ).called(1);
      verify(
        () => dio.get<dynamic>(
          ApiEndpoints.jobSeekers,
          queryParameters: {'search': 'dev', 'page': 1, 'per_page': 10},
          cancelToken: any(named: 'cancelToken'),
        ),
      ).called(1);
    });

    test('filterCandidates delegates empty filter and falls back on 404', () async {
      when(
        () => dio.get<dynamic>(
          ApiEndpoints.jobSeekers,
          queryParameters: any(named: 'queryParameters'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (_) async => _response(ApiEndpoints.jobSeekers, [_candidateJson(20)]),
      );
      final emptyRes = await dataSource.filterCandidates(
        const CandidateSearchFilterModel(),
      );
      expect(emptyRes.candidates.first.id, '20');

      when(
        () => dio.get<dynamic>(
          ApiEndpoints.jobSeekersFilter,
          queryParameters: any(named: 'queryParameters'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenThrow(_notFound(ApiEndpoints.jobSeekersFilter));

      const filter = CandidateSearchFilterModel(countryId: 2, gender: 'ذكر');
      final fallbackRes = await dataSource.filterCandidates(filter);
      expect(fallbackRes.candidates.first.id, '20');
      verify(
        () => dio.get<dynamic>(
          ApiEndpoints.jobSeekers,
          queryParameters: {
            'country_id': 2,
            'gender': 'ذكر',
            'gender_id': 1,
            'page': 1,
            'per_page': 10,
          },
          cancelToken: any(named: 'cancelToken'),
        ),
      ).called(1);
    });

    test('getTopCountries and getPopularProfessions fall back on 404 with caps', () async {
      when(() => dio.get<dynamic>(ApiEndpoints.countriesTop6))
          .thenThrow(_notFound(ApiEndpoints.countriesTop6));
      when(() => dio.get<dynamic>(ApiEndpoints.countries)).thenAnswer(
        (_) async => _response(ApiEndpoints.countries, {
          'data': List.generate(8, (i) => {'id': i + 1, 'name': 'Country $i'}),
        }),
      );
      final countries = await dataSource.getTopCountries();
      expect(countries, hasLength(6));

      when(() => dio.get<dynamic>(ApiEndpoints.professionsPopular))
          .thenThrow(_notFound(ApiEndpoints.professionsPopular));
      when(() => dio.get<dynamic>(ApiEndpoints.professions)).thenAnswer(
        (_) async => _response(ApiEndpoints.professions, {
          'data': List.generate(
            12,
            (i) => {'id': i + 1, 'title': 'Profession $i'},
          ),
        }),
      );
      final professions = await dataSource.getPopularProfessions();
      expect(professions, hasLength(10));
    });
  });

  group('CandidateSearchFilterEntity & Model characterization', () {
    test('hasActiveFilters, activeFilterCount, and toQueryParams preserve rules', () {
      const empty = CandidateSearchFilterEntity();
      expect(empty.hasActiveFilters, isFalse);
      expect(empty.activeFilterCount, 0);
      expect(CandidateSearchFilterModel.fromEntity(empty).toQueryParams(), isEmpty);

      const queryOnly = CandidateSearchFilterEntity(searchQuery: '  ahmed  ');
      expect(queryOnly.hasActiveFilters, isTrue);
      expect(queryOnly.activeFilterCount, 0);
      expect(CandidateSearchFilterModel.fromEntity(queryOnly).toQueryParams(), {
        'keyword': 'ahmed',
        'search': 'ahmed',
        'q': 'ahmed',
      });

      const allValues = CandidateSearchFilterEntity(
        countryName: 'الكل',
        professionName: 'الكل',
        gender: 'الكل',
      );
      expect(allValues.hasActiveFilters, isFalse);
      expect(allValues.activeFilterCount, 0);
      expect(
        CandidateSearchFilterModel.fromEntity(allValues).toQueryParams(),
        isEmpty,
      );

      const full = CandidateSearchFilterEntity(
        searchQuery: 'eng',
        countryId: 1,
        countryName: 'Egypt',
        professionId: 2,
        professionName: 'Engineer',
        gender: 'أنثى',
        isValidPassport: true,
        experienceLevelId: 3,
        qualificationId: 4,
      );
      expect(full.hasActiveFilters, isTrue);
      expect(full.activeFilterCount, 6);
      expect(CandidateSearchFilterModel.fromEntity(full).toQueryParams(), {
        'keyword': 'eng',
        'search': 'eng',
        'q': 'eng',
        'country_id': 1,
        'country': 'Egypt',
        'profession_id': 2,
        'profession': 'Engineer',
        'gender': 'أنثى',
        'gender_id': 2,
        'passport_status': 1,
        'is_valid_passport': 1,
        'has_passport': 1,
        'experience_level_id': 3,
        'qualification_id': 4,
      });
    });
  });

  group('CandidateSearchBloc characterization', () {
    late _MockGetInitial getInitial;
    late _MockSearch search;
    late _MockFilter filter;
    late _MockGetLookups getLookups;

    CandidateSearchBloc buildBloc() => CandidateSearchBloc(
      getInitialCandidatesUseCase: getInitial,
      searchCandidatesUseCase: search,
      filterCandidatesUseCase: filter,
      getCandidateSearchLookupsUseCase: getLookups,
    );

    setUp(() {
      getInitial = _MockGetInitial();
      search = _MockSearch();
      filter = _MockFilter();
      getLookups = _MockGetLookups();

      when(() => getLookups.call()).thenAnswer(
        (_) async => const Right(
          CandidateSearchLookupsEntity(
            topCountries: [],
            popularProfessions: [],
          ),
        ),
      );
    });

    test('queryChanged debounces 400ms and empty query refetches immediately', () async {
      when(() => search.call(any())).thenAnswer(
        (_) async => const Right(
          PaginatedCandidatesEntity(
            candidates: [CandidateEntity(id: '1', name: 'A', profession: 'D')],
            currentPage: 1,
            hasMore: false,
          ),
        ),
      );
      when(() => getInitial.call(any())).thenAnswer(
        (_) async => const Right(
          PaginatedCandidatesEntity(
            candidates: [],
            currentPage: 1,
            hasMore: false,
          ),
        ),
      );

      final bloc = buildBloc();
      addTearDown(bloc.close);

      bloc.add(const CandidateSearchEvent.queryChanged('eng'));
      await Future<void>.delayed(const Duration(milliseconds: 150));
      verifyNever(() => search.call(any()));

      await Future<void>.delayed(const Duration(milliseconds: 350));
      verify(
        () => search.call(
          any(
            that: isA<SearchCandidatesParams>().having(
              (p) => p.query,
              'query',
              'eng',
            ),
          ),
        ),
      ).called(1);

      bloc.add(const CandidateSearchEvent.queryChanged(''));
      await pumpEventQueue();
      verify(() => getInitial.call(any())).called(1);
    });

    test('filterApplied routes to filterCandidates and filterReset preserves searchQuery', () async {
      when(() => filter.call(any())).thenAnswer(
        (_) async => const Right(
          PaginatedCandidatesEntity(
            candidates: [],
            currentPage: 1,
            hasMore: false,
          ),
        ),
      );
      when(() => search.call(any())).thenAnswer(
        (_) async => const Right(
          PaginatedCandidatesEntity(
            candidates: [],
            currentPage: 1,
            hasMore: false,
          ),
        ),
      );

      final bloc = buildBloc();
      addTearDown(bloc.close);

      const applied = CandidateSearchFilterEntity(
        searchQuery: 'ali',
        countryId: 5,
      );
      bloc.add(const CandidateSearchEvent.filterApplied(applied));
      await pumpEventQueue();

      verify(
        () => filter.call(
          any(
            that: isA<FilterCandidatesParams>().having(
              (p) => p.filter,
              'filter',
              applied,
            ),
          ),
        ),
      ).called(1);

      bloc.add(const CandidateSearchEvent.filterReset());
      await pumpEventQueue();

      expect(bloc.state.activeFilter.searchQuery, 'ali');
      expect(bloc.state.activeFilter.countryId, isNull);
      verify(
        () => search.call(
          any(
            that: isA<SearchCandidatesParams>().having(
              (p) => p.query,
              'query',
              'ali',
            ),
          ),
        ),
      ).called(1);
    });

    test('bookmarkSynced updates single candidate isSaved', () async {
      final bloc = buildBloc()
        ..emit(
          const CandidateSearchState(
            status: CandidateSearchStatus.success,
            candidates: [
              CandidateEntity(id: '1', name: 'A', profession: 'D'),
              CandidateEntity(id: '2', name: 'B', profession: 'Q'),
            ],
          ),
        )
        ..add(
          const CandidateSearchEvent.bookmarkSynced(
            candidateId: '2',
            isSaved: true,
          ),
        );
      await pumpEventQueue();
      expect(bloc.state.candidates[0].isSaved, isFalse);
      expect(bloc.state.candidates[1].isSaved, isTrue);
      await bloc.close();
    });

    test('superseded fetch generation drops stale response and refresh keeps status', () async {
      final first = Completer<PaginatedCandidatesEntity>();
      final second = Completer<PaginatedCandidatesEntity>();
      var callCount = 0;

      when(() => getInitial.call(any())).thenAnswer((_) async {
        callCount++;
        return Right(await (callCount == 1 ? first.future : second.future));
      });

      final bloc = buildBloc()
        ..emit(
          const CandidateSearchState(
            status: CandidateSearchStatus.success,
            candidates: [
              CandidateEntity(id: 'old', name: 'Old', profession: 'Dev'),
            ],
          ),
        );
      addTearDown(bloc.close);

      final f1 = bloc.fetch(isRefresh: true);
      await Future<void>.delayed(Duration.zero);
      expect(bloc.state.status, CandidateSearchStatus.success);

      final f2 = bloc.fetch(isRefresh: true);
      await Future<void>.delayed(Duration.zero);

      second.complete(
        const PaginatedCandidatesEntity(
          candidates: [
            CandidateEntity(id: 'fresh', name: 'Fresh', profession: 'Dev'),
          ],
          currentPage: 1,
          hasMore: false,
        ),
      );
      await f2;
      first.complete(
        const PaginatedCandidatesEntity(
          candidates: [
            CandidateEntity(id: 'stale', name: 'Stale', profession: 'Dev'),
          ],
          currentPage: 1,
          hasMore: false,
        ),
      );
      await f1;

      expect(bloc.state.candidates.map((c) => c.id), ['fresh']);
    });
  });

  group('CandidateSearch widgets & responsive RTL/LTR characterization', () {
    late _MockCandidateSearchBloc searchBloc;
    late _MockBookmarksBloc bookmarksBloc;
    late _MockNotificationsBloc notificationsBloc;

    setUp(() {
      searchBloc = _MockCandidateSearchBloc();
      bookmarksBloc = _MockBookmarksBloc();
      notificationsBloc = _MockNotificationsBloc();

      when(() => bookmarksBloc.state).thenReturn(const BookmarksState());
      when(() => notificationsBloc.state).thenReturn(
        const NotificationsState(status: NotificationListStatus.success),
      );
      when(() => notificationsBloc.loadNotifications())
          .thenAnswer((_) async {});

      sl
        ..pushNewScope()
        ..registerSingleton<NotificationsBloc>(notificationsBloc);
    });

    tearDown(() async {
      await sl.popScope();
    });

    Widget wrap(Widget child, {Locale locale = const Locale('ar')}) =>
        MaterialApp(
          theme: AppTheme.light,
          locale: locale,
          supportedLocales: S.delegate.supportedLocales,
          localizationsDelegates: const [
            S.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          home: MultiBlocProvider(
            providers: [
              BlocProvider<CandidateSearchBloc>.value(value: searchBloc),
              BlocProvider<BookmarksBloc>.value(value: bookmarksBloc),
              BlocProvider<NotificationsBloc>.value(value: notificationsBloc),
            ],
            child: Scaffold(body: child),
          ),
        );

    for (final locale in const [Locale('ar'), Locale('en')]) {
      for (final size in const [Size(320, 568), Size(768, 1024)]) {
        testWidgets(
          'CandidateSearchTab renders overflow-free in ${locale.languageCode} at ${size.width.toInt()}x${size.height.toInt()}',
          (tester) async {
            tester.view.physicalSize = size;
            tester.view.devicePixelRatio = 1.0;
            addTearDown(tester.view.reset);

            when(() => searchBloc.state).thenReturn(
              const CandidateSearchState(
                status: CandidateSearchStatus.success,
                hasMore: false,
                candidates: [
                  CandidateEntity(
                    id: '1',
                    name: 'Ahmed Ali',
                    profession: 'Engineer',
                    currentCountry: 'Egypt',
                    targetCountries: 'KSA',
                    isValidPassport: true,
                  ),
                  CandidateEntity(
                    id: '2',
                    name: 'Sara Hassan',
                    profession: 'Designer',
                    currentCountry: 'UAE',
                    targetCountries: 'Qatar',
                  ),
                ],
              ),
            );

            await tester.pumpWidget(
              wrap(
                CandidateSearchTab(onViewCandidateProfile: (_) {}),
                locale: locale,
              ),
            );
            await tester.pump();
            await tester.pump(const Duration(milliseconds: 500));
            expect(tester.takeException(), isNull);
          },
        );
      }
    }

    testWidgets('CandidateSearchTab failure state shows network error and retries on button tap', (
      tester,
    ) async {
      when(() => searchBloc.state).thenReturn(
        const CandidateSearchState(
          status: CandidateSearchStatus.failure,
          failure: CandidateSearchFailure.network(),
        ),
      );

      await tester.pumpWidget(
        wrap(CandidateSearchTab(onViewCandidateProfile: (_) {})),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 500));

      expect(
        find.byIcon(Icons.signal_wifi_connected_no_internet_4_rounded),
        findsOneWidget,
      );
      await tester.tap(find.byType(ElevatedButton));
      await tester.pump();
      verify(
        () => searchBloc.add(const CandidateSearchEvent.fetchRequested()),
      ).called(1);
    });

    testWidgets('CandidateActiveFiltersBar removes individual chip and resets filters', (
      tester,
    ) async {
      const active = CandidateSearchFilterEntity(
        countryId: 1,
        countryName: 'Egypt',
        professionId: 2,
        professionName: 'Engineer',
        gender: 'ذكر',
        isValidPassport: true,
      );
      when(() => searchBloc.state).thenReturn(
        const CandidateSearchState(activeFilter: active),
      );

      await tester.pumpWidget(
        wrap(const CandidateActiveFiltersBar(), locale: const Locale('en')),
      );
      await tester.pump();

      expect(find.text('Egypt'), findsOneWidget);
      expect(find.text('Engineer'), findsOneWidget);
      expect(find.text('Male'), findsOneWidget);
      expect(find.text('Valid Passport'), findsOneWidget);

      await tester.tap(find.byIcon(Icons.close_rounded).first);
      await tester.pump();
      verify(
        () => searchBloc.add(
          CandidateSearchEvent.filterApplied(
            active.copyWith(countryId: null, countryName: null),
          ),
        ),
      ).called(1);

      await tester.tap(find.text('Reset'));
      await tester.pump();
      verify(
        () => searchBloc.add(const CandidateSearchEvent.filterReset()),
      ).called(1);
    });

    testWidgets('CandidateFilterBottomSheet preserves untouched fields on apply and clears on reset', (
      tester,
    ) async {
      CandidateSearchFilterEntity? applied;
      const initial = CandidateSearchFilterEntity(
        searchQuery: 'ali',
        countryId: 1,
        countryName: 'Egypt',
        experienceLevelId: 7,
        experienceYears: '5',
        qualificationId: 9,
      );

      await tester.pumpWidget(
        wrap(
          CandidateFilterBottomSheet(
            initialFilter: initial,
            topCountries: const [CountryEntity(id: 1, name: 'Egypt')],
            popularProfessions: const [
              ProfessionEntity(id: 2, name: 'Engineer'),
            ],
            onApplyFilter: (f) => applied = f,
          ),
          locale: const Locale('en'),
        ),
      );
      await tester.pump();

      await tester.tap(find.text('Reset'));
      await tester.pump();
      await tester.tap(find.text('Apply Filters'));
      await tester.pump();

      expect(applied, isNotNull);
      expect(applied!.searchQuery, 'ali');
      expect(applied!.countryId, isNull);
      expect(applied!.experienceLevelId, 7);
      expect(applied!.experienceYears, '5');
      expect(applied!.qualificationId, 9);
    });
  });
}
