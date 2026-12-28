import 'package:bloc_test/bloc_test.dart';
import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:flutter_test/flutter_test.dart';
import 'package:m_kemet/core/di/service_locator.dart';
import 'package:m_kemet/core/theme/app_theme.dart';
import 'package:m_kemet/core/widgets/feedback/empty_state.dart';
import 'package:m_kemet/core/widgets/feedback/network_error_widget.dart';
import 'package:m_kemet/features/bookmarks/presentation/saved/bloc/bookmarks_bloc.dart';
import 'package:m_kemet/features/bookmarks/presentation/saved/bloc/bookmarks_event.dart';
import 'package:m_kemet/features/bookmarks/presentation/saved/bloc/bookmarks_state.dart';
import 'package:m_kemet/features/candidate_search/domain/entities/search/candidate_search_filter_entity.dart';
import 'package:m_kemet/features/candidate_search/domain/entities/shared/candidate_search_failure.dart';
import 'package:m_kemet/features/candidate_search/presentation/search/bloc/candidate_search_bloc.dart';
import 'package:m_kemet/features/candidate_search/presentation/search/bloc/candidate_search_event.dart';
import 'package:m_kemet/features/candidate_search/presentation/search/bloc/candidate_search_state.dart';
import 'package:m_kemet/features/candidate_search/presentation/search/candidate_search_tab.dart';
import 'package:m_kemet/features/candidate_search/presentation/search/widgets/candidate_active_filters_bar.dart';
import 'package:m_kemet/features/candidate_search/presentation/search/widgets/candidate_card.dart';
import 'package:m_kemet/features/notifications/presentation/notifications/bloc/notifications_bloc.dart';
import 'package:m_kemet/features/notifications/presentation/notifications/bloc/notifications_event.dart';
import 'package:m_kemet/features/notifications/presentation/notifications/bloc/notifications_state.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:m_kemet/shared/domain/entities/candidate_entity.dart';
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

  setUpAll(() {
    registerFallbackValue(const CandidateSearchEvent.loadMoreRequested());
    registerFallbackValue(const CandidateSearchEvent.fetchRequested());
  });

  setUp(() async {
    searchBloc = _MockCandidateSearchBloc();
    bookmarksBloc = _MockBookmarksBloc();
    notificationsBloc = _MockNotificationsBloc();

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
    await sl.popScope();
  });

  Widget buildSubject() => MaterialApp(
    theme: AppTheme.light,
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
        BlocProvider<NotificationsBloc>.value(value: notificationsBloc),
      ],
      child: Scaffold(
        body: CandidateSearchTab(onViewCandidateProfile: (_) {}),
      ),
    ),
  );

  testWidgets(
    'bypasses Skeletonizer when loaded, sets cacheExtent=800, and keys cards directly',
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
      expect(find.bySubtype<Skeletonizer>(), findsNothing);

      final scrollView = tester.widget<CustomScrollView>(
        find.byType(CustomScrollView),
      );
      expect(scrollView.scrollCacheExtent, const ScrollCacheExtent.pixels(800));

      for (final candidate in candidates) {
        expect(find.byKey(ValueKey<String>(candidate.id)), findsOneWidget);
      }
    },
  );

  testWidgets(
    'renders per-row RepaintBoundary Skeletonizer for both initial and loading states',
    (tester) async {
      tester.view.physicalSize = const Size(400, 800);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      for (final status in const [
        CandidateSearchStatus.initial,
        CandidateSearchStatus.loading,
      ]) {
        when(() => searchBloc.state).thenReturn(
          CandidateSearchState(status: status),
        );

        await tester.pumpWidget(buildSubject());
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 500));

        expect(find.byType(SliverSkeletonizer), findsNothing);
        expect(find.bySubtype<Skeletonizer>(), findsWidgets);
        expect(find.byType(EmptyState), findsNothing);
        expect(
          find.byKey(const ValueKey<String>('skeleton-0')),
          findsOneWidget,
        );
      }
    },
  );

  testWidgets(
    'shows NetworkErrorWidget on failure without loadMore dispatch on scroll',
    (tester) async {
      when(() => searchBloc.state).thenReturn(
        const CandidateSearchState(
          status: CandidateSearchStatus.failure,
          failure: CandidateSearchFailure.network(),
        ),
      );

      await tester.pumpWidget(buildSubject());
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 500));

      expect(find.byType(NetworkErrorWidget), findsOneWidget);

      await tester.drag(find.byType(CustomScrollView), const Offset(0, -500));
      await tester.pump();

      verifyNever(
        () => searchBloc.add(const CandidateSearchEvent.loadMoreRequested()),
      );

      await tester.tap(find.byType(ElevatedButton));
      await tester.pump();
      verify(
        () => searchBloc.add(const CandidateSearchEvent.fetchRequested()),
      ).called(1);
    },
  );

  testWidgets(
    'does not add trailing 100px spacer after EmptyState',
    (tester) async {
      when(() => searchBloc.state).thenReturn(
        const CandidateSearchState(
          status: CandidateSearchStatus.success,
          hasMore: false,
        ),
      );

      await tester.pumpWidget(buildSubject());
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 500));

      expect(find.byType(EmptyState), findsOneWidget);
      final spacer = find.byWidgetPredicate(
        (w) => w is SizedBox && w.height == 100,
      );
      expect(spacer, findsNothing);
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
    'scroll-to-top button is wrapped in direct PositionedDirectional, ignores pointers when hidden, and uses RepaintBoundary',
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

      final stackFinder = find.ancestor(
        of: iconFinder,
        matching: find.byType(Stack),
      );
      final stack = tester.widget<Stack>(stackFinder.first);
      expect(stack.children.last, isA<PositionedDirectional>());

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

  testWidgets(
    'active filter bar keeps compact vertical gap between search bar, chips, and first card',
    (tester) async {
      tester.view.physicalSize = const Size(400, 800);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      when(() => searchBloc.state).thenReturn(
        CandidateSearchState(
          status: CandidateSearchStatus.success,
          candidates: _makeCandidates(1),
          activeFilter: const CandidateSearchFilterEntity(
            countryId: 1,
            countryName: 'الأردن',
          ),
          hasMore: false,
        ),
      );

      await tester.pumpWidget(buildSubject());
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 500));

      final searchRect = tester.getRect(find.byType(TextFormField));
      final chipRowRect = tester.getRect(
        find.descendant(
          of: find.byType(CandidateActiveFiltersBar),
          matching: find.byType(Row),
        ).first,
      );
      final chipRect = tester.getRect(find.text('الأردن'));
      final cardRect = tester.getRect(find.byType(CandidateCard));

      expect(chipRowRect.height, lessThanOrEqualTo(36.0));
      expect(chipRect.top - searchRect.bottom, lessThanOrEqualTo(20.0));
      expect(cardRect.top - chipRect.bottom, lessThanOrEqualTo(24.0));
    },
  );

  testWidgets(
    'search field and filter button have matching height and top/bottom alignment',
    (tester) async {
      tester.view.physicalSize = const Size(400, 800);
      tester.view.devicePixelRatio = 1.0;
      tester.platformDispatcher.textScaleFactorTestValue = 1.5;
      addTearDown(tester.view.reset);
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);

      when(() => searchBloc.state).thenReturn(
        CandidateSearchState(
          status: CandidateSearchStatus.success,
          candidates: _makeCandidates(1),
          activeFilter: const CandidateSearchFilterEntity(
            countryId: 1,
            countryName: 'الأردن',
          ),
          hasMore: false,
        ),
      );

      await tester.pumpWidget(buildSubject());
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 500));

      final searchRect = tester.getRect(find.byType(TextFormField));
      final filterBtnRect = tester.getRect(
        find.ancestor(
          of: find.byIcon(Icons.tune_rounded),
          matching: find.byType(InkWell),
        ).first,
      );
      final badgeRect = tester.getRect(
        find.ancestor(
          of: find.text('1'),
          matching: find.byType(Container),
        ).first,
      );

      // Heights and vertical edges match even when text metrics are taller (e.g. Cairo / 1.5x scale).
      expect((searchRect.height - filterBtnRect.height).abs(), lessThanOrEqualTo(1.0));
      expect((searchRect.top - filterBtnRect.top).abs(), lessThanOrEqualTo(1.0));
      // Badge floats on the inner top-right corner in RTL (faces the search-bar gap, never clipped).
      expect(badgeRect.left, greaterThanOrEqualTo(filterBtnRect.left));
      expect(badgeRect.right, greaterThan(filterBtnRect.right));
      expect(badgeRect.top, lessThan(filterBtnRect.top));
    },
  );

  testWidgets(
    'EmptyState and scroll-to-top button reuse extendBody bottomInset without double-counting',
    (tester) async {
      tester.view.physicalSize = const Size(400, 800);
      tester.view.devicePixelRatio = 1.0;
      tester.view.padding = const FakeViewPadding(bottom: 92);
      addTearDown(tester.view.reset);

      when(() => searchBloc.state).thenReturn(
        const CandidateSearchState(
          status: CandidateSearchStatus.success,
          hasMore: false,
        ),
      );

      await tester.pumpWidget(buildSubject());
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 500));

      final sliverPaddingFinder = find.ancestor(
        of: find.byType(EmptyState),
        matching: find.byType(SliverPadding),
      );
      expect(
        tester.widgetList<SliverPadding>(sliverPaddingFinder).any(
          (w) => w.padding.resolve(TextDirection.rtl).bottom == 92.0,
        ),
        isTrue,
      );

      final scrollToTopFinder = find.ancestor(
        of: find.byIcon(Icons.keyboard_arrow_up_rounded),
        matching: find.byType(PositionedDirectional),
      );
      final positioned = tester.widget<PositionedDirectional>(
        scrollToTopFinder.first,
      );
      expect(positioned.bottom, 92.0);
    },
  );
}
