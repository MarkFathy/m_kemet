import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:flutter_test/flutter_test.dart';
import 'package:m_kemet/core/bloc/app_bloc.dart';
import 'package:m_kemet/core/bloc/app_event.dart';
import 'package:m_kemet/core/bloc/app_state.dart';
import 'package:m_kemet/core/di/service_locator.dart';
import 'package:m_kemet/core/network/internet_connection_service.dart';
import 'package:m_kemet/core/widgets/layout/floating_bottom_nav_bar.dart';
import 'package:m_kemet/features/auth/presentation/shared/bloc/auth_bloc.dart';
import 'package:m_kemet/features/auth/presentation/shared/bloc/auth_event.dart';
import 'package:m_kemet/features/auth/presentation/shared/bloc/auth_state.dart';
import 'package:m_kemet/features/bookmarks/presentation/saved/bloc/bookmarks_bloc.dart';
import 'package:m_kemet/features/bookmarks/presentation/saved/bloc/bookmarks_event.dart';
import 'package:m_kemet/features/bookmarks/presentation/saved/bloc/bookmarks_state.dart';
import 'package:m_kemet/features/candidate_search/presentation/search/bloc/candidate_search_bloc.dart';
import 'package:m_kemet/features/candidate_search/presentation/search/bloc/candidate_search_event.dart';
import 'package:m_kemet/features/candidate_search/presentation/search/bloc/candidate_search_state.dart';
import 'package:m_kemet/features/company/presentation/main/bloc/company_main_bloc.dart';
import 'package:m_kemet/features/company/presentation/main/company_main_page.dart';
import 'package:m_kemet/features/company/presentation/profile/company_profile_tab.dart';
import 'package:m_kemet/features/company/presentation/requests/bloc/company_requests_bloc.dart';
import 'package:m_kemet/features/company/presentation/requests/bloc/company_requests_event.dart';
import 'package:m_kemet/features/company/presentation/requests/bloc/company_requests_state.dart';
import 'package:m_kemet/features/company/presentation/requests/company_requests_tab.dart';
import 'package:m_kemet/features/company/presentation/settings/company_settings_tab.dart';
import 'package:m_kemet/features/notifications/presentation/notifications/bloc/notifications_bloc.dart';
import 'package:m_kemet/features/notifications/presentation/notifications/bloc/notifications_event.dart';
import 'package:m_kemet/features/notifications/presentation/notifications/bloc/notifications_state.dart';
import 'package:m_kemet/generated/l10n.dart';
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

void main() {
  late _MockCandidateSearchBloc searchBloc;
  late _MockBookmarksBloc bookmarksBloc;
  late _MockAuthBloc authBloc;
  late _MockCompanyRequestsBloc requestsBloc;
  late _MockNotificationsBloc notificationsBloc;
  late _MockAppBloc appBloc;
  late _MockInternetConnectionService internetService;
  late StreamController<void> restoreController;

  setUpAll(() {
    registerFallbackValue(const CandidateSearchEvent.fetchRequested());
    registerFallbackValue(const BookmarksFetchRequested());
    registerFallbackValue(const CompanyRequestsEvent.fetchRequested());
  });

  setUp(() {
    searchBloc = _MockCandidateSearchBloc();
    bookmarksBloc = _MockBookmarksBloc();
    authBloc = _MockAuthBloc();
    requestsBloc = _MockCompanyRequestsBloc();
    notificationsBloc = _MockNotificationsBloc();
    appBloc = _MockAppBloc();
    internetService = _MockInternetConnectionService();
    restoreController = StreamController<void>.broadcast();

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
    when(() => notificationsBloc.loadNotifications()).thenAnswer((_) async {});
    when(() => appBloc.state).thenReturn(
      const AppState(locale: Locale('ar')),
    );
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

  testWidgets('FloatingBottomNavBar is wrapped in a RepaintBoundary', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          bottomNavigationBar: FloatingBottomNavBar(
            currentIndex: 0,
            onTap: (_) {},
            items: const [
              FloatingNavItem(icon: Icons.home, label: 'Home'),
              FloatingNavItem(icon: Icons.settings, label: 'Settings'),
            ],
          ),
        ),
      ),
    );

    final repaintBoundary = find.descendant(
      of: find.byType(FloatingBottomNavBar),
      matching: find.byType(RepaintBoundary),
    );
    expect(repaintBoundary, findsWidgets);
  });

  testWidgets(
    'CompanyMainPage lazily mounts inactive tabs and disables their TickerMode',
    (tester) async {
      await tester.pumpWidget(buildSubject());
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 500));

      expect(find.byType(RequestsTab, skipOffstage: false), findsNothing);
      expect(find.byType(ProfileTab, skipOffstage: false), findsNothing);
      expect(find.byType(SettingsTab, skipOffstage: false), findsNothing);

      final indexedStack = tester.widget<IndexedStack>(
        find.byType(IndexedStack),
      );
      expect(indexedStack.children.length, 4);
      expect((indexedStack.children[0] as TickerMode).enabled, isTrue);
      expect((indexedStack.children[1] as TickerMode).enabled, isFalse);
      expect((indexedStack.children[2] as TickerMode).enabled, isFalse);
      expect((indexedStack.children[3] as TickerMode).enabled, isFalse);

      await tester.tap(find.byIcon(Icons.assignment_outlined));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 500));

      expect(find.byType(RequestsTab), findsOneWidget);
      final updatedStack = tester.widget<IndexedStack>(
        find.byType(IndexedStack),
      );
      expect((updatedStack.children[0] as TickerMode).enabled, isFalse);
      expect((updatedStack.children[1] as TickerMode).enabled, isTrue);
    },
  );

  testWidgets(
    'BookmarksBloc listener skips bookmarksSynced when bookmarkedIds contents are unchanged',
    (tester) async {
      final bookmarksController = StreamController<BookmarksState>.broadcast();
      addTearDown(bookmarksController.close);

      when(() => bookmarksBloc.state).thenReturn(
        const BookmarksState(bookmarkedIds: {'1'}),
      );
      when(() => bookmarksBloc.stream).thenAnswer(
        (_) => bookmarksController.stream,
      );

      await tester.pumpWidget(buildSubject());
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 500));

      final freshSet = <String>{}..add('1');
      bookmarksController.add(
        BookmarksState(
          bookmarkedIds: freshSet,
          feedback: BookmarksFeedback.added,
        ),
      );
      await tester.pump();

      verifyNever(
        () => searchBloc.add(
          any(that: isA<BookmarksSynced>()),
        ),
      );
    },
  );
}
