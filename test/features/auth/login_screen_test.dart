import 'package:bloc_test/bloc_test.dart';
import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:flutter_test/flutter_test.dart';
import 'package:m_kemet/core/di/service_locator.dart';
import 'package:m_kemet/core/theme/app_theme.dart';
import 'package:m_kemet/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:m_kemet/features/auth/presentation/bloc/auth_event.dart';
import 'package:m_kemet/features/auth/presentation/bloc/auth_state.dart';
import 'package:m_kemet/features/auth/presentation/view/login_screen.dart';
import 'package:m_kemet/features/user_type_selection/domain/entities/user_type.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';

class _MockAuthBloc extends MockBloc<AuthEvent, AuthState>
    implements AuthBloc {}

void main() {
  late _MockAuthBloc authBloc;

  setUpAll(() {
    registerFallbackValue(UserType.jobSeeker);
  });

  setUp(() async {
    await sl.reset();
    authBloc = _MockAuthBloc();
    when(() => authBloc.close()).thenAnswer((_) async {});
    when(() => authBloc.state).thenReturn(const AuthState());
    when(() => authBloc.setUserType(any())).thenReturn(null);
    when(
      () => authBloc.login(
        email: any(named: 'email'),
        password: any(named: 'password'),
        fallbackUserType: any(named: 'fallbackUserType'),
      ),
    ).thenAnswer((_) async {});

    sl.registerFactory<AuthBloc>(() => authBloc);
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

  testWidgets('LoginScreen validates empty fields and submits valid credentials', (
    tester,
  ) async {
    await tester.pumpWidget(
      wrap(const LoginScreen(userType: UserType.jobSeeker)),
    );
    await tester.pump();

    // Tap login without input -> validation blocks login call
    await tester.tap(find.byType(ElevatedButton));
    await tester.pump();
    verifyNever(
      () => authBloc.login(
        email: any(named: 'email'),
        password: any(named: 'password'),
        fallbackUserType: any(named: 'fallbackUserType'),
      ),
    );

    final fields = find.byType(TextFormField);
    expect(fields, findsNWidgets(2));
    await tester.enterText(fields.at(0), 'user@kemet.com');
    await tester.enterText(fields.at(1), 'Password123');
    await tester.tap(find.byType(ElevatedButton));
    await tester.pump();

    verify(
      () => authBloc.login(
        email: 'user@kemet.com',
        password: 'Password123',
        fallbackUserType: UserType.jobSeeker,
      ),
    ).called(1);
  });
}
