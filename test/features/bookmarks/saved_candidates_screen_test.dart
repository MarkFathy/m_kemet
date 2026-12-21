import 'package:bloc_test/bloc_test.dart';
import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:flutter_test/flutter_test.dart';
import 'package:m_kemet/core/di/service_locator.dart';
import 'package:m_kemet/core/services/internet_connection_service.dart';
import 'package:m_kemet/core/theme/app_theme.dart';
import 'package:m_kemet/core/widgets/feedback/empty_state.dart';
import 'package:m_kemet/features/bookmarks/presentation/bloc/bookmarks_bloc.dart';
import 'package:m_kemet/features/bookmarks/presentation/bloc/bookmarks_event.dart';
import 'package:m_kemet/features/bookmarks/presentation/bloc/bookmarks_state.dart';
import 'package:m_kemet/features/bookmarks/presentation/view/saved_candidates_screen.dart';
import 'package:m_kemet/features/candidate_search/presentation/widgets/candidate_card.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:m_kemet/shared/domain/entities/candidate_entity.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';

class _MockBookmarksBloc extends MockBloc<BookmarksEvent, BookmarksState>
    implements BookmarksBloc {}

class _MockInternetService extends Mock implements IInternetConnectionService {}

void main() {
  late _MockBookmarksBloc bookmarksBloc;
  late _MockInternetService internetService;

  setUpAll(() {
    registerFallbackValue(const BookmarksFetchRequested());
  });

  setUp(() async {
    await sl.reset();
    bookmarksBloc = _MockBookmarksBloc();
    internetService = _MockInternetService();
    when(() => internetService.connectivityRestoredStream)
        .thenAnswer((_) => const Stream.empty());
    when(() => bookmarksBloc.close()).thenAnswer((_) async {});
    sl
      ..registerLazySingleton<BookmarksBloc>(() => bookmarksBloc)
      ..registerLazySingleton<IInternetConnectionService>(() => internetService);
  });

  tearDown(() async => sl.reset());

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

  testWidgets('SavedCandidatesScreen shows EmptyState when empty', (
    tester,
  ) async {
    when(() => bookmarksBloc.state).thenReturn(
      const BookmarksState(status: BookmarksStatus.success),
    );

    await tester.pumpWidget(wrap(const SavedCandidatesScreen()));
    await tester.pump();
    expect(find.byType(EmptyState), findsOneWidget);
  });

  testWidgets('SavedCandidatesScreen shows CandidateCard when populated', (
    tester,
  ) async {
    const candidate = CandidateEntity(
      id: '1',
      name: 'Ahmed',
      profession: 'Electrician',
      isSaved: true,
    );
    when(() => bookmarksBloc.state).thenReturn(
      const BookmarksState(
        status: BookmarksStatus.success,
        bookmarkedCandidates: [candidate],
        bookmarkedIds: {'1'},
      ),
    );

    await tester.pumpWidget(wrap(const SavedCandidatesScreen()));
    await tester.pump();
    expect(find.byType(CandidateCard), findsOneWidget);
    expect(find.text('Ahmed'), findsOneWidget);
  });
}
