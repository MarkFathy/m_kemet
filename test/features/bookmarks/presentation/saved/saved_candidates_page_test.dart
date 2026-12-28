import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:flutter_test/flutter_test.dart';
import 'package:m_kemet/core/di/service_locator.dart';
import 'package:m_kemet/core/network/internet_connection_service.dart';
import 'package:m_kemet/core/theme/app_theme.dart';
import 'package:m_kemet/core/widgets/feedback/empty_state.dart';
import 'package:m_kemet/features/bookmarks/presentation/saved/bloc/bookmarks_bloc.dart';
import 'package:m_kemet/features/bookmarks/presentation/saved/bloc/bookmarks_event.dart';
import 'package:m_kemet/features/bookmarks/presentation/saved/bloc/bookmarks_state.dart';
import 'package:m_kemet/features/bookmarks/presentation/saved/saved_candidates_page.dart';
import 'package:m_kemet/features/candidate_search/presentation/search/widgets/candidate_card.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:m_kemet/shared/domain/entities/candidate_entity.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';

class _MockBookmarksBloc extends MockBloc<BookmarksEvent, BookmarksState>
    implements BookmarksBloc {}

class _MockInternetConnectionService extends Mock
    implements IInternetConnectionService {}

void main() {
  late _MockBookmarksBloc bloc;
  late _MockInternetConnectionService internetService;
  late StreamController<void> restoreController;

  setUpAll(() {
    registerFallbackValue(const BookmarksEvent.fetchRequested());
  });

  setUp(() async {
    await sl.reset();
    bloc = _MockBookmarksBloc();
    internetService = _MockInternetConnectionService();
    restoreController = StreamController<void>.broadcast();
    when(() => bloc.close()).thenAnswer((_) async {});
    when(
      () => internetService.connectivityRestoredStream,
    ).thenAnswer((_) => restoreController.stream);
    sl
      ..registerLazySingleton<BookmarksBloc>(() => bloc)
      ..registerSingleton<IInternetConnectionService>(internetService);
  });

  tearDown(() async {
    await restoreController.close();
    await sl.reset();
  });

  Widget wrap(Widget child) => MaterialApp(
    theme: AppTheme.light,
    locale: const Locale('ar'),
    supportedLocales: S.delegate.supportedLocales,
    localizationsDelegates: const [
      S.delegate,
      GlobalMaterialLocalizations.delegate,
      GlobalWidgetsLocalizations.delegate,
      GlobalCupertinoLocalizations.delegate,
    ],
    home: child,
  );

  testWidgets('SavedCandidatesPage shows EmptyState when empty', (
    tester,
  ) async {
    when(() => bloc.state).thenReturn(
      const BookmarksState(status: BookmarksStatus.success),
    );
    await tester.pumpWidget(wrap(const SavedCandidatesPage()));
    await tester.pump();
    expect(find.byType(EmptyState), findsOneWidget);
  });

  testWidgets('SavedCandidatesPage shows CandidateCard when populated', (
    tester,
  ) async {
    const candidate = CandidateEntity(
      id: '10',
      name: 'Mona Ali',
      profession: 'Nurse',
      isSaved: true,
    );
    when(() => bloc.state).thenReturn(
      const BookmarksState(
        status: BookmarksStatus.success,
        bookmarkedCandidates: [candidate],
        bookmarkedIds: {'10'},
      ),
    );
    await tester.pumpWidget(wrap(const SavedCandidatesPage()));
    await tester.pump();
    expect(find.byType(CandidateCard), findsOneWidget);
    expect(find.text('Mona Ali'), findsOneWidget);
  });
}
