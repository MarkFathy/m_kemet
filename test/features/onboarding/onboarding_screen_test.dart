import 'package:bloc_test/bloc_test.dart';
import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:flutter_test/flutter_test.dart';
import 'package:m_kemet/core/di/service_locator.dart';
import 'package:m_kemet/core/theme/app_theme.dart';
import 'package:m_kemet/features/onboarding/domain/entities/onboarding_entity.dart';
import 'package:m_kemet/features/onboarding/presentation/bloc/onboarding_bloc.dart';
import 'package:m_kemet/features/onboarding/presentation/bloc/onboarding_event.dart';
import 'package:m_kemet/features/onboarding/presentation/bloc/onboarding_state.dart';
import 'package:m_kemet/features/onboarding/presentation/view/onboarding_screen.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';

class _MockOnboardingBloc extends MockBloc<OnboardingEvent, OnboardingState>
    implements OnboardingBloc {}

void main() {
  late _MockOnboardingBloc bloc;

  setUpAll(() {
    registerFallbackValue(const OnboardingLoadRequested());
  });

  setUp(() async {
    await sl.reset();
    bloc = _MockOnboardingBloc();
    when(() => bloc.close()).thenAnswer((_) async {});
    sl.registerFactory<OnboardingBloc>(() => bloc);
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

  testWidgets('OnboardingScreen renders pages and dispatches OnboardingFinished on skip', (
    tester,
  ) async {
    const pages = [
      OnboardingEntity(
        title: 'First Title',
        subTitle: 'First Subtitle',
        imagePath: 'assets/pngs/onboarding1.png',
      ),
      OnboardingEntity(
        title: 'Second Title',
        subTitle: 'Second Subtitle',
        imagePath: 'assets/pngs/onboarding2.png',
      ),
    ];

    when(() => bloc.state).thenReturn(
      const OnboardingState(pages: pages, currentPage: 0, isLastPage: false),
    );

    await tester.pumpWidget(wrap(const OnboardingScreen()));
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));

    expect(find.text('First Title'), findsOneWidget);
    verify(() => bloc.add(any(that: isA<OnboardingLoadRequested>()))).called(1);

    await tester.tap(find.byType(TextButton));
    await tester.pump(const Duration(seconds: 1));
    verify(() => bloc.add(any(that: isA<OnboardingFinished>()))).called(1);
  });
}
