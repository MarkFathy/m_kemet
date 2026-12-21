import 'package:bloc_test/bloc_test.dart';
import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:flutter_test/flutter_test.dart';
import 'package:m_kemet/core/di/service_locator.dart';
import 'package:m_kemet/core/theme/app_theme.dart';
import 'package:m_kemet/features/auth/domain/entities/term_entity.dart';
import 'package:m_kemet/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:m_kemet/features/auth/presentation/bloc/auth_event.dart';
import 'package:m_kemet/features/auth/presentation/bloc/auth_state.dart';
import 'package:m_kemet/features/auth/presentation/view/terms_and_conditions_screen.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';

class _MockAuthBloc extends MockBloc<AuthEvent, AuthState>
    implements AuthBloc {}

void main() {
  late _MockAuthBloc authBloc;

  setUp(() async {
    await sl.reset();
    authBloc = _MockAuthBloc();
    when(() => authBloc.close()).thenAnswer((_) async {});
    when(() => authBloc.fetchTerms()).thenAnswer((_) async {});
    sl.registerFactory<AuthBloc>(() => authBloc);
  });

  tearDown(() async => sl.reset());

  testWidgets('TermsAndConditionsScreen renders terms list when loaded', (
    tester,
  ) async {
    when(() => authBloc.state).thenReturn(
      const AuthState(
        terms: [
          TermEntity(
            id: 1,
            slug: 'privacy',
            title: 'Privacy Policy',
            desc: 'Your data is safe.',
          ),
        ],
      ),
    );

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
        home: const TermsAndConditionsScreen(),
      ),
    );
    await tester.pump();

    verify(() => authBloc.fetchTerms()).called(1);
    expect(find.text('Privacy Policy'), findsOneWidget);
    expect(find.text('Your data is safe.'), findsOneWidget);
  });
}
