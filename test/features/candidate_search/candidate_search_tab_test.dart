import 'package:bloc_test/bloc_test.dart';
import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:flutter_test/flutter_test.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:m_kemet/src/core/di/service_locator.dart';
import 'package:m_kemet/src/features/bookmarks/presentation/bloc/bookmarks_bloc.dart';
import 'package:m_kemet/src/features/bookmarks/presentation/bloc/bookmarks_event.dart';
import 'package:m_kemet/src/features/bookmarks/presentation/bloc/bookmarks_state.dart';
import 'package:m_kemet/src/features/candidate_search/presentation/bloc/candidate_search_bloc.dart';
import 'package:m_kemet/src/features/candidate_search/presentation/bloc/candidate_search_event.dart';
import 'package:m_kemet/src/features/candidate_search/presentation/bloc/candidate_search_state.dart';
import 'package:m_kemet/src/features/candidate_search/presentation/widgets/candidate_search_tab.dart';
import 'package:m_kemet/src/features/company/domain/entities/candidate_entity.dart';
import 'package:m_kemet/src/features/notifications/presentation/bloc/notifications_bloc.dart';
import 'package:m_kemet/src/features/notifications/presentation/bloc/notifications_event.dart';
import 'package:m_kemet/src/features/notifications/presentation/bloc/notifications_state.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';
import 'package:skeletonizer/skeletonizer.dart';

class _MockCandidateSearchBloc
    extends MockBloc<CandidateSearchEvent, CandidateSearchState>
    implements CandidateSearchBloc {}

class _MockBookmarksBloc extends MockBloc<BookmarksEvent, BookmarksState>
    implements BookmarksBloc {}

class _MockNotificationsBloc
    extends MockBloc<NotificationsEvent, NotificationsState>
    implements NotificationsBloc {}

List<CandidateEntity> _makeCandidates(int count) => List.generate(
  count,
  (i) => CandidateEntity(
    id: 'c-$i',
    name: 'مرشح $i',
    profession: 'مهندس',
    currentCountry: 'مصر',
    targetCountries: 'السعودية',
    isValidPassport: true,
  ),
);

void main() {
  late _MockCandidateSearchBloc searchBloc;
  late _MockBookmarksBloc bookmarksBloc;
  late _MockNotificationsBloc notificationsBloc;
  late TextEditingController searchController;

  setUpAll(() {
    registerFallbackValue(const CandidateSearchEvent.loadMoreRequested());
  });

  setUp(() async {
    searchBloc = _MockCandidateSearchBloc();
    bookmarksBloc = _MockBookmarksBloc();
    notificationsBloc = _MockNotificationsBloc();
    searchController = TextEditingController();

    when(() => bookmarksBloc.state).thenReturn(const BookmarksState());
    when(() => notificationsBloc.state).thenReturn(
      const NotificationsState(status: NotificationListStatus.success),
    );
    when(() => notificationsBloc.loadNotifications()).thenAnswer((_) async {});

    sl
      ..pushNewScope()
      ..registerSingleton<NotificationsBloc>(notificationsBloc);
  });

  tearDown(() async {
    searchController.dispose();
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
    home: MultiBlocProvider(
      providers: [
        BlocProvider<CandidateSearchBloc>.value(value: searchBloc),
        BlocProvider<BookmarksBloc>.value(value: bookmarksBloc),
      ],
      child: Scaffold(
        body: CandidateSearchTab(
          searchController: searchController,
          onViewCandidateProfile: (_) {},
        ),
      ),
    ),
  );

  testWidgets(
    'bypasses Skeletonizer when loaded, sets cacheExtent=800, and keys cards',
    (tester) async {
      tester.view.physicalSize = const Size(400, 800);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      final candidates = _makeCandidates(3);
      when(() => searchBloc.state).thenReturn(
        CandidateSearchState(
          status: CandidateSearchStatus.success,
          candidates: candidates,
          hasMore: false,
        ),
      );

      await tester.pumpWidget(buildSubject());
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 500));

      expect(find.byType(SliverSkeletonizer), findsNothing);

      final scrollView = tester.widget<CustomScrollView>(
        find.byType(CustomScrollView),
      );
      expect(scrollView.scrollCacheExtent, const ScrollCacheExtent.pixels(800));

      for (final candidate in candidates) {
        final keyedFinder = find.byKey(ValueKey<String>(candidate.id));
        expect(keyedFinder, findsOneWidget);
        expect(tester.widget(keyedFinder), isA<Padding>());
      }
    },
  );

  testWidgets('wraps list in Skeletonizer when loading with unique item keys', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(400, 800);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    when(() => searchBloc.state).thenReturn(
      const CandidateSearchState(status: CandidateSearchStatus.loading),
    );

    await tester.pumpWidget(buildSubject());
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));

    expect(find.byType(SliverSkeletonizer), findsOneWidget);
    expect(find.byKey(const ValueKey<String>('skeleton-0')), findsOneWidget);
  });

  testWidgets(
    'does not dispatch loadMoreRequested when scrolling on failure state',
    (tester) async {
      when(() => searchBloc.state).thenReturn(
        const CandidateSearchState(
          status: CandidateSearchStatus.failure,
          errorMessage: 'network error',
        ),
      );

      await tester.pumpWidget(buildSubject());
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 500));

      await tester.drag(find.byType(CustomScrollView), const Offset(0, -500));
      await tester.pump();

      verifyNever(
        () => searchBloc.add(const CandidateSearchEvent.loadMoreRequested()),
      );
    },
  );

  testWidgets(
    'does not dispatch loadMoreRequested when scrolling to bottom with hasMore=false',
    (tester) async {
      final candidates = _makeCandidates(15);
      when(() => searchBloc.state).thenReturn(
        CandidateSearchState(
          status: CandidateSearchStatus.success,
          candidates: candidates,
          hasMore: false,
        ),
      );

      await tester.pumpWidget(buildSubject());
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 500));

      await tester.drag(find.byType(CustomScrollView), const Offset(0, -3000));
      await tester.pump();

      verifyNever(
        () => searchBloc.add(const CandidateSearchEvent.loadMoreRequested()),
      );
    },
  );

  testWidgets(
    'scroll-to-top button ignores pointers when hidden and is isolated in RepaintBoundary',
    (tester) async {
      when(() => searchBloc.state).thenReturn(
        CandidateSearchState(
          status: CandidateSearchStatus.success,
          candidates: _makeCandidates(3),
          hasMore: false,
        ),
      );

      await tester.pumpWidget(buildSubject());
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 500));

      final iconFinder = find.byIcon(Icons.keyboard_arrow_up_rounded);
      expect(iconFinder, findsOneWidget);

      final ignorePointerFinder = find.ancestor(
        of: iconFinder,
        matching: find.byType(IgnorePointer),
      );
      expect(
        tester.widgetList<IgnorePointer>(ignorePointerFinder).any(
          (w) => w.ignoring,
        ),
        isTrue,
      );

      final repaintBoundaryFinder = find.ancestor(
        of: iconFinder,
        matching: find.byType(RepaintBoundary),
      );
      expect(repaintBoundaryFinder, findsWidgets);
    },
  );
}
