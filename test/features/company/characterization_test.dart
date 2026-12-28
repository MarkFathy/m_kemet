import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:m_kemet/core/bloc/app_bloc.dart';
import 'package:m_kemet/core/bloc/app_event.dart';
import 'package:m_kemet/core/bloc/app_state.dart';
import 'package:m_kemet/core/di/service_locator.dart';
import 'package:m_kemet/core/network/dio_client.dart';
import 'package:m_kemet/core/network/internet_connection_service.dart';
import 'package:m_kemet/features/auth/presentation/shared/bloc/auth_bloc.dart';
import 'package:m_kemet/features/auth/presentation/shared/bloc/auth_event.dart';
import 'package:m_kemet/features/auth/presentation/shared/bloc/auth_state.dart';
import 'package:m_kemet/features/bookmarks/presentation/saved/bloc/bookmarks_bloc.dart';
import 'package:m_kemet/features/bookmarks/presentation/saved/bloc/bookmarks_event.dart';
import 'package:m_kemet/features/bookmarks/presentation/saved/bloc/bookmarks_state.dart';
import 'package:m_kemet/features/candidate_search/presentation/search/bloc/candidate_search_bloc.dart';
import 'package:m_kemet/features/candidate_search/presentation/search/bloc/candidate_search_event.dart';
import 'package:m_kemet/features/candidate_search/presentation/search/bloc/candidate_search_state.dart';
import 'package:m_kemet/features/company/data/datasources/candidate_remote_data_source.dart';
import 'package:m_kemet/features/company/domain/entities/candidate_detail/contact_request_result_entity.dart';
import 'package:m_kemet/features/company/domain/entities/requests/company_contact_request_entity.dart';
import 'package:m_kemet/features/company/domain/entities/shared/company_failure.dart';
import 'package:m_kemet/features/company/domain/repositories/candidate_repository.dart';
import 'package:m_kemet/features/company/domain/usecases/candidate_detail/get_candidate_detail_usecase.dart';
import 'package:m_kemet/features/company/domain/usecases/candidate_detail/send_contact_request_usecase.dart';
import 'package:m_kemet/features/company/domain/usecases/requests/get_company_contact_requests_usecase.dart';
import 'package:m_kemet/features/company/presentation/candidate_detail/bloc/candidate_detail_bloc.dart';
import 'package:m_kemet/features/company/presentation/candidate_detail/bloc/candidate_detail_event.dart';
import 'package:m_kemet/features/company/presentation/candidate_detail/bloc/candidate_detail_state.dart';
import 'package:m_kemet/features/company/presentation/main/bloc/company_main_bloc.dart';
import 'package:m_kemet/features/company/presentation/main/company_main_page.dart';
import 'package:m_kemet/features/company/presentation/requests/bloc/company_requests_bloc.dart';
import 'package:m_kemet/features/company/presentation/requests/bloc/company_requests_event.dart';
import 'package:m_kemet/features/company/presentation/requests/bloc/company_requests_state.dart';
import 'package:m_kemet/features/notifications/presentation/notifications/bloc/notifications_bloc.dart';
import 'package:m_kemet/features/notifications/presentation/notifications/bloc/notifications_event.dart';
import 'package:m_kemet/features/notifications/presentation/notifications/bloc/notifications_state.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:m_kemet/shared/domain/entities/candidate_entity.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';

class _MockCandidateSearchBloc
    extends MockBloc<CandidateSearchEvent, CandidateSearchState>
    implements CandidateSearchBloc {}

class _MockBookmarksBloc extends MockBloc<BookmarksEvent, BookmarksState>
    implements BookmarksBloc {}

class _MockAuthBloc extends MockBloc<AuthEvent, AuthState>
    implements AuthBloc {}

class _MockCompanyRequestsBloc
    extends MockBloc<CompanyRequestsEvent, CompanyRequestsState>
    implements CompanyRequestsBloc {}

class _MockNotificationsBloc
    extends MockBloc<NotificationsEvent, NotificationsState>
    implements NotificationsBloc {}

class _MockAppBloc extends MockBloc<AppEvent, AppState> implements AppBloc {}

class _MockInternetConnectionService extends Mock
    implements IInternetConnectionService {}

class _MockCandidateRepository extends Mock implements CandidateRepository {}

class _MockDioClient extends Mock implements DioClient {}

class _MockDio extends Mock implements Dio {}

void main() {
  setUpAll(() {
    registerFallbackValue(const CandidateSearchEvent.fetchRequested());
    registerFallbackValue(const BookmarksFetchRequested());
    registerFallbackValue(const CompanyRequestsEvent.fetchRequested());
  });

  group('CompanyMainPage characterization', () {
    late _MockCandidateSearchBloc searchBloc;
    late _MockBookmarksBloc bookmarksBloc;
    late _MockAuthBloc authBloc;
    late _MockCompanyRequestsBloc requestsBloc;
    late _MockNotificationsBloc notificationsBloc;
    late _MockAppBloc appBloc;
    late _MockInternetConnectionService internetService;
    late StreamController<void> restoreController;
    late StreamController<AppState> appStateController;

    setUp(() {
      searchBloc = _MockCandidateSearchBloc();
      bookmarksBloc = _MockBookmarksBloc();
      authBloc = _MockAuthBloc();
      requestsBloc = _MockCompanyRequestsBloc();
      notificationsBloc = _MockNotificationsBloc();
      appBloc = _MockAppBloc();
      internetService = _MockInternetConnectionService();
      restoreController = StreamController<void>.broadcast();
      appStateController = StreamController<AppState>.broadcast();

      when(() => searchBloc.state).thenReturn(
        const CandidateSearchState(status: CandidateSearchStatus.success),
      );
      when(() => searchBloc.close()).thenAnswer((_) async {});
      when(() => bookmarksBloc.state).thenReturn(const BookmarksState());
      when(() => authBloc.state).thenReturn(const AuthState());
      when(() => authBloc.getProfile()).thenAnswer((_) async {});
      when(() => authBloc.close()).thenAnswer((_) async {});
      when(() => requestsBloc.state).thenReturn(
        const CompanyRequestsState(status: CompanyRequestsStatus.success),
      );
      when(() => notificationsBloc.state).thenReturn(
        const NotificationsState(status: NotificationListStatus.success),
      );
      when(() => notificationsBloc.loadNotifications())
          .thenAnswer((_) async {});
      when(() => appBloc.state).thenReturn(
        const AppState(locale: Locale('ar')),
      );
      when(() => appBloc.stream).thenAnswer((_) => appStateController.stream);
      when(
        () => internetService.connectivityRestoredStream,
      ).thenAnswer((_) => restoreController.stream);

      sl
        ..pushNewScope()
        ..registerFactoryParam<CompanyMainBloc, int, void>(
          (initialIndex, _) => CompanyMainBloc(initialIndex: initialIndex),
        )
        ..registerFactory<CandidateSearchBloc>(() => searchBloc)
        ..registerFactory<AuthBloc>(() => authBloc)
        ..registerSingleton<BookmarksBloc>(bookmarksBloc)
        ..registerSingleton<CompanyRequestsBloc>(requestsBloc)
        ..registerSingleton<NotificationsBloc>(notificationsBloc)
        ..registerSingleton<IInternetConnectionService>(internetService);
    });

    tearDown(() async {
      await restoreController.close();
      await appStateController.close();
      await sl.popScope();
    });

    Widget buildSubject() => MaterialApp(
      locale: const Locale('ar'),
      localizationsDelegates: const [
        S.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: S.delegate.supportedLocales,
      home: BlocProvider<AppBloc>.value(
        value: appBloc,
        child: const CompanyMainPage(),
      ),
    );

    testWidgets('initial mount triggers fetches on all 4 blocs', (
      tester,
    ) async {
      await tester.pumpWidget(buildSubject());
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 500));

      verify(
        () => searchBloc.add(const CandidateSearchEvent.fetchRequested()),
      ).called(1);
      verify(() => bookmarksBloc.add(const BookmarksFetchRequested()))
          .called(1);
      verify(() => authBloc.getProfile()).called(1);
      verify(
        () => requestsBloc.add(const CompanyRequestsEvent.fetchRequested()),
      ).called(1);
    });

    testWidgets(
      'connectivity restore refreshes Search/Bookmarks/Auth without duplicating CompanyRequests',
      (tester) async {
        await tester.pumpWidget(buildSubject());
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 500));

        clearInteractions(searchBloc);
        clearInteractions(bookmarksBloc);
        clearInteractions(authBloc);
        clearInteractions(requestsBloc);

        restoreController.add(null);
        await tester.pump();

        verify(
          () => searchBloc.add(const CandidateSearchEvent.fetchRequested()),
        ).called(1);
        verify(() => bookmarksBloc.add(const BookmarksFetchRequested()))
            .called(1);
        verify(() => authBloc.getProfile()).called(1);
        verifyNever(() => requestsBloc.add(any()));
      },
    );

    testWidgets('locale change refreshes all 4 blocs with refreshLookups', (
      tester,
    ) async {
      await tester.pumpWidget(buildSubject());
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 500));

      clearInteractions(searchBloc);
      clearInteractions(bookmarksBloc);
      clearInteractions(authBloc);
      clearInteractions(requestsBloc);

      appStateController.add(const AppState(locale: Locale('en')));
      await tester.pump();

      verify(
        () => searchBloc.add(
          const CandidateSearchEvent.fetchRequested(refreshLookups: true),
        ),
      ).called(1);
      verify(() => bookmarksBloc.add(const BookmarksFetchRequested()))
          .called(1);
      verify(() => authBloc.getProfile()).called(1);
      verify(
        () => requestsBloc.add(
          const CompanyRequestsEvent.fetchRequested(isRefresh: true),
        ),
      ).called(1);
    });
  });

  group('CandidateDetailBloc characterization', () {
    late _MockCandidateRepository repo;
    late _MockCompanyRequestsBloc requestsBloc;

    const candidate = CandidateEntity(
      id: '42',
      userId: 77,
      name: 'Omar',
      profession: 'Engineer',
    );

    setUp(() {
      repo = _MockCandidateRepository();
      requestsBloc = _MockCompanyRequestsBloc();

      when(() => repo.isCandidateContactRequested(any())).thenReturn(false);
      when(() => repo.getCachedContactStatus(any())).thenReturn(null);
      when(
        () => repo.cacheCandidateContactRequest(any(), any()),
      ).thenAnswer((_) async {});
      when(
        () => repo.clearCandidateContactRequestCache(any()),
      ).thenAnswer((_) async {});
    });

    CandidateDetailBloc createBloc() => CandidateDetailBloc(
      getCandidateDetailUseCase: GetCandidateDetailUseCase(repo),
      sendContactRequestUseCase: SendContactRequestUseCase(repo),
      getCompanyContactRequestsUseCase: GetCompanyContactRequestsUseCase(repo),
      candidateRepository: repo,
      companyRequestsBloc: requestsBloc,
      initialCandidate: candidate,
    );

    test('local cache marks candidate initially contact-requested', () async {
      when(() => repo.isCandidateContactRequested('42')).thenReturn(true);
      when(() => repo.getCachedContactStatus('42')).thenReturn('Pending');

      final bloc = createBloc();
      expect(bloc.state.isContactRequestSent, isTrue);
      expect(bloc.state.contactRequestStatusLabel, 'Pending');
      await bloc.close();
    });

    test(
      'rejected detail clears cache and sets isContactRequestSent to false',
      () async {
        when(
          () => repo.getCandidateDetail(
            '42',
            cancellation: any(named: 'cancellation'),
          ),
        ).thenAnswer(
          (_) async => Right(
            candidate.copyWith(
              isContactRequested: true,
              contactRequestStatus: 'rejected',
            ),
          ),
        );

        final bloc = createBloc();
        final done = bloc.stream.firstWhere(
          (s) => s.status == CandidateDetailStatus.success,
        );
        bloc.add(const CandidateDetailEvent.fetchRequested());
        await done;

        expect(bloc.state.isContactRequestSent, isFalse);
        verify(() => repo.clearCandidateContactRequestCache('42')).called(1);
        verify(() => repo.clearCandidateContactRequestCache('77')).called(1);
        await bloc.close();
      },
    );

    test(
      'matching request by userId sets isContactRequestSent and caches',
      () async {
        when(
          () => repo.getCandidateDetail(
            '42',
            cancellation: any(named: 'cancellation'),
          ),
        ).thenAnswer((_) async => const Right(candidate));
        when(
          () => repo.getCompanyContactRequests(
            cancellation: any(named: 'cancellation'),
          ),
        ).thenAnswer(
          (_) async => const Right([
            CompanyContactRequestEntity(
              id: 99,
              name: 'Omar',
              profession: 'Engineer',
              status: 'approved',
              statusLabel: 'Approved',
              candidate: CandidateEntity(
                id: 'other-id',
                userId: 77,
                name: 'Omar',
                profession: 'Engineer',
              ),
            ),
          ]),
        );

        final bloc = createBloc();
        final done = bloc.stream.firstWhere(
          (s) => s.status == CandidateDetailStatus.success,
        );
        bloc.add(const CandidateDetailEvent.fetchRequested());
        await done;

        expect(bloc.state.isContactRequestSent, isTrue);
        expect(bloc.state.contactRequestStatusLabel, 'Approved');
        verify(() => repo.cacheCandidateContactRequest('42', 'Approved'))
            .called(1);
        await bloc.close();
      },
    );

    test(
      'sendContactRequest caches, emits sent state, and refreshes requestsBloc',
      () async {
        when(
          () => repo.sendContactRequest(
            '42',
            cancellation: any(named: 'cancellation'),
          ),
        ).thenAnswer(
          (_) async => const Right(
            ContactRequestResultEntity(
              message: 'Request sent',
              statusLabel: 'Under Review',
            ),
          ),
        );

        final bloc = createBloc();
        final done = bloc.stream.firstWhere((s) => s.isContactRequestSent);
        bloc.add(const CandidateDetailEvent.contactRequestSent());
        await done;

        expect(bloc.state.isContactRequestSent, isTrue);
        expect(bloc.state.contactRequestMessage, 'Request sent');
        expect(bloc.state.contactRequestStatusLabel, 'Under Review');
        verify(() => repo.cacheCandidateContactRequest('42', 'Under Review'))
            .called(1);
        verify(
          () => requestsBloc.add(
            const CompanyRequestsEvent.fetchRequested(isRefresh: true),
          ),
        ).called(1);
        await bloc.close();
      },
    );

    test('bookmarkToggled and bookmarkSynced update isSaved', () async {
      final bloc = createBloc();

      final toggled = bloc.stream.first;
      bloc.add(const CandidateDetailEvent.bookmarkToggled());
      await toggled;
      expect(bloc.state.candidate.isSaved, isTrue);

      final synced = bloc.stream.first;
      bloc.add(const CandidateDetailEvent.bookmarkSynced(false));
      await synced;
      expect(bloc.state.candidate.isSaved, isFalse);

      await bloc.close();
    });
  });

  group('CompanyRequestsBloc characterization', () {
    late _MockCandidateRepository repo;

    const sample = CompanyContactRequestEntity(
      id: 1,
      name: 'Ahmed',
      profession: 'Welder',
      status: 'pending',
      statusLabel: 'Pending',
    );

    setUp(() {
      repo = _MockCandidateRepository();
    });

    test(
      'fetch(isRefresh: true) with items skips loading and completes completer on failure',
      () async {
        when(
          () => repo.getCompanyContactRequests(
            cancellation: any(named: 'cancellation'),
          ),
        ).thenAnswer((_) async => const Right([sample]));
        final bloc = CompanyRequestsBloc(
          getRequestsUseCase: GetCompanyContactRequestsUseCase(repo),
        );
        await bloc.fetch();

        final emitted = <CompanyRequestsState>[];
        final sub = bloc.stream.listen(emitted.add);

        when(
          () => repo.getCompanyContactRequests(
            cancellation: any(named: 'cancellation'),
          ),
        ).thenAnswer(
          (_) async => const Left(
            CompanyFailure.server(statusCode: 500, backendMessage: 'Boom'),
          ),
        );

        await bloc.fetch(isRefresh: true);
        await sub.cancel();

        expect(
          emitted.any((s) => s.status == CompanyRequestsStatus.loading),
          isFalse,
        );
        expect(emitted.last.status, CompanyRequestsStatus.failure);
        expect(emitted.last.requests, [sample]);
        await bloc.close();
      },
    );
  });

  group('CandidateRemoteDataSourceImpl characterization', () {
    test('merges root-level contact request keys into nested candidate', () async {
      final dioClient = _MockDioClient();
      final dio = _MockDio();
      when(() => dioClient.dio).thenReturn(dio);
      when(
        () => dio.get<dynamic>(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (_) async => Response<dynamic>(
          requestOptions: RequestOptions(path: '/api/job-seekers/42'),
          data: {
            'data': {
              'candidate': {
                'id': 42,
                'name': 'Tariq',
                'profession_title': 'Electrician',
              },
              'has_contact_request': true,
              'status_label': 'Pending Review',
            },
          },
        ),
      );

      final dataSource = CandidateRemoteDataSourceImpl(dioClient);
      final entity = await dataSource.getCandidateDetail('42');

      expect(entity.id, '42');
      expect(entity.isContactRequested, isTrue);
    });
  });
}
