import 'package:bloc_test/bloc_test.dart';
import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:flutter_test/flutter_test.dart';
import 'package:m_kemet/core/di/service_locator.dart';
import 'package:m_kemet/core/theme/app_theme.dart';
import 'package:m_kemet/features/bookmarks/presentation/bloc/bookmarks_bloc.dart';
import 'package:m_kemet/features/bookmarks/presentation/bloc/bookmarks_event.dart';
import 'package:m_kemet/features/bookmarks/presentation/bloc/bookmarks_state.dart';
import 'package:m_kemet/features/company/presentation/bloc/candidate_detail_bloc.dart';
import 'package:m_kemet/features/company/presentation/bloc/candidate_detail_event.dart';
import 'package:m_kemet/features/company/presentation/bloc/candidate_detail_state.dart';
import 'package:m_kemet/features/company/presentation/view/candidate_detail_screen.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:m_kemet/shared/domain/entities/candidate_entity.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';

class _MockCandidateDetailBloc
    extends MockBloc<CandidateDetailEvent, CandidateDetailState>
    implements CandidateDetailBloc {}

class _MockBookmarksBloc extends MockBloc<BookmarksEvent, BookmarksState>
    implements BookmarksBloc {}

void main() {
  late _MockCandidateDetailBloc detailBloc;
  late _MockBookmarksBloc bookmarksBloc;

  const candidate = CandidateEntity(
    id: '10',
    name: 'Karim Adel',
    profession: 'Mechanic',
    experienceYears: '4 years',
  );

  setUp(() async {
    await sl.reset();
    detailBloc = _MockCandidateDetailBloc();
    bookmarksBloc = _MockBookmarksBloc();

    when(() => detailBloc.close()).thenAnswer((_) async {});
    when(() => detailBloc.fetchCandidateDetail()).thenAnswer((_) async {});
    when(() => detailBloc.state).thenReturn(
      const CandidateDetailState(
        candidate: candidate,
        status: CandidateDetailStatus.success,
      ),
    );

    when(() => bookmarksBloc.close()).thenAnswer((_) async {});
    when(() => bookmarksBloc.state).thenReturn(const BookmarksState());

    sl
      ..registerFactoryParam<CandidateDetailBloc, CandidateEntity, void>(
        (_, __) => detailBloc,
      )
      ..registerLazySingleton<BookmarksBloc>(() => bookmarksBloc);
  });

  tearDown(() async => sl.reset());

  testWidgets('CandidateDetailScreen renders candidate name and profession', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light,
        locale: const Locale('ar'),
        supportedLocales: S.delegate.supportedLocales,
        localizationsDelegates: const [
          S.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        home: const CandidateDetailScreen(candidate: candidate),
      ),
    );
    await tester.pump();

    expect(find.text('Karim Adel'), findsOneWidget);
    expect(find.text('Mechanic'), findsOneWidget);
  });
}
