import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:flutter_test/flutter_test.dart';
import 'package:m_kemet/core/theme/app_theme.dart';
import 'package:m_kemet/core/widgets/inputs/default_text_field.dart';
import 'package:m_kemet/features/bookmarks/presentation/saved/bloc/bookmarks_bloc.dart';
import 'package:m_kemet/features/bookmarks/presentation/saved/bloc/bookmarks_event.dart';
import 'package:m_kemet/features/bookmarks/presentation/saved/bloc/bookmarks_state.dart';
import 'package:m_kemet/features/candidate_search/domain/entities/search/candidate_search_filter_entity.dart';
import 'package:m_kemet/features/candidate_search/presentation/search/bloc/candidate_search_bloc.dart';
import 'package:m_kemet/features/candidate_search/presentation/search/bloc/candidate_search_event.dart';
import 'package:m_kemet/features/candidate_search/presentation/search/bloc/candidate_search_state.dart';
import 'package:m_kemet/features/candidate_search/presentation/search/widgets/candidate_active_filters_bar.dart';
import 'package:m_kemet/features/candidate_search/presentation/search/widgets/candidate_results_sliver_list.dart';
import 'package:m_kemet/features/candidate_search/presentation/search/widgets/candidate_search_bar.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:m_kemet/shared/domain/entities/candidate_entity.dart';
import 'package:m_kemet/shared/domain/entities/country_entity.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';

class _MockCandidateSearchBloc
    extends MockBloc<CandidateSearchEvent, CandidateSearchState>
    implements CandidateSearchBloc {}

class _MockBookmarksBloc extends MockBloc<BookmarksEvent, BookmarksState>
    implements BookmarksBloc {}

void main() {
  late _MockCandidateSearchBloc searchBloc;
  late _MockBookmarksBloc bookmarksBloc;
  late TextEditingController searchController;
  late StreamController<CandidateSearchState> controller;

  setUp(() {
    searchBloc = _MockCandidateSearchBloc();
    bookmarksBloc = _MockBookmarksBloc();
    searchController = TextEditingController();
    controller = StreamController<CandidateSearchState>.broadcast();
    when(() => bookmarksBloc.state).thenReturn(const BookmarksState());
  });

  tearDown(() async {
    searchController.dispose();
    await controller.close();
  });

  Widget wrap(Widget child) => MaterialApp(
    theme: AppTheme.light,
    locale: const Locale('en'),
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
      ],
      child: Scaffold(body: child),
    ),
  );

  testWidgets(
    'CandidateSearchBar badge BlocSelector only rebuilds the badge, never DefaultTextField',
    (tester) async {
      const initial = CandidateSearchState(
        status: CandidateSearchStatus.success,
        activeFilter: CandidateSearchFilterEntity(countryId: 1),
      );
      when(() => searchBloc.state).thenReturn(initial);
      whenListen(searchBloc, controller.stream, initialState: initial);

      await tester.pumpWidget(
        wrap(CandidateSearchBar(controller: searchController)),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 500));

      final fieldBefore = tester.widget<DefaultTextField>(
        find.byType(DefaultTextField),
      );
      expect(find.text('1'), findsOneWidget);

      final unrelated = initial.copyWith(
        isLoadingMore: true,
        candidates: const [
          CandidateEntity(id: '1', name: 'Ali', profession: 'Dev'),
        ],
      );
      when(() => searchBloc.state).thenReturn(unrelated);
      controller.add(unrelated);
      await tester.runAsync(() => Future<void>.delayed(Duration.zero));
      await tester.pump();

      expect(
        identical(
          fieldBefore,
          tester.widget<DefaultTextField>(find.byType(DefaultTextField)),
        ),
        isTrue,
      );
      expect(find.text('1'), findsOneWidget);

      final filterChanged = unrelated.copyWith(
        activeFilter: const CandidateSearchFilterEntity(
          countryId: 1,
          professionId: 2,
        ),
      );
      when(() => searchBloc.state).thenReturn(filterChanged);
      controller.add(filterChanged);
      await tester.runAsync(() => Future<void>.delayed(Duration.zero));
      await tester.pump();

      // DefaultTextField stays identical even when filterCount changes!
      expect(
        identical(
          fieldBefore,
          tester.widget<DefaultTextField>(find.byType(DefaultTextField)),
        ),
        isTrue,
        reason: 'BlocSelector wraps only the badge, never DefaultTextField',
      );
      expect(find.text('2'), findsOneWidget);
    },
  );

  testWidgets(
    'CandidateActiveFiltersBar and CandidateResultsSliverList internal selectors isolate unrelated updates',
    (tester) async {
      const initial = CandidateSearchState(
        status: CandidateSearchStatus.success,
        candidates: [
          CandidateEntity(id: '1', name: 'Ali', profession: 'Dev'),
        ],
        activeFilter: CandidateSearchFilterEntity(
          countryId: 1,
          countryName: 'Egypt',
        ),
      );
      when(() => searchBloc.state).thenReturn(initial);
      whenListen(searchBloc, controller.stream, initialState: initial);

      await tester.pumpWidget(
        wrap(
          CustomScrollView(
            slivers: [
              const SliverToBoxAdapter(child: CandidateActiveFiltersBar()),
              CandidateResultsSliverList(onViewCandidateProfile: (_) {}),
            ],
          ),
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 500));

      final chipTextBefore = tester.widget<Text>(find.text('Egypt'));
      final resultsBefore = tester.widget<SliverList>(find.byType(SliverList));

      // Lookup-only change must NOT rebuild CandidateActiveFiltersBar or CandidateResultsSliverList.
      final lookupsChanged = initial.copyWith(
        lookupsLoading: true,
        topCountries: const [CountryEntity(id: 1, name: 'Egypt')],
      );
      when(() => searchBloc.state).thenReturn(lookupsChanged);
      controller.add(lookupsChanged);
      await tester.runAsync(() => Future<void>.delayed(Duration.zero));
      await tester.pump();

      expect(
        identical(chipTextBefore, tester.widget<Text>(find.text('Egypt'))),
        isTrue,
      );
      expect(
        identical(
          resultsBefore,
          tester.widget<SliverList>(find.byType(SliverList)),
        ),
        isTrue,
      );

      // Candidates change rebuilds CandidateResultsSliverList without rebuilding CandidateActiveFiltersBar.
      final candidatesChanged = lookupsChanged.copyWith(
        candidates: const [
          CandidateEntity(id: '1', name: 'Ali', profession: 'Dev'),
          CandidateEntity(id: '2', name: 'Mona', profession: 'QA'),
        ],
      );
      when(() => searchBloc.state).thenReturn(candidatesChanged);
      controller.add(candidatesChanged);
      await tester.runAsync(() => Future<void>.delayed(Duration.zero));
      await tester.pump();

      expect(
        identical(chipTextBefore, tester.widget<Text>(find.text('Egypt'))),
        isTrue,
      );
      expect(
        identical(
          resultsBefore,
          tester.widget<SliverList>(find.byType(SliverList)),
        ),
        isFalse,
      );
      expect(find.text('Mona'), findsOneWidget);

      // Active filter change rebuilds CandidateActiveFiltersBar.
      final filterChanged = candidatesChanged.copyWith(
        activeFilter: const CandidateSearchFilterEntity(
          professionId: 3,
          professionName: 'Architect',
        ),
      );
      when(() => searchBloc.state).thenReturn(filterChanged);
      controller.add(filterChanged);
      await tester.runAsync(() => Future<void>.delayed(Duration.zero));
      await tester.pump();

      expect(find.text('Architect'), findsOneWidget);
      expect(find.text('Egypt'), findsNothing);
    },
  );
}
