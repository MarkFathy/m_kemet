import 'package:bloc_test/bloc_test.dart';
import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:flutter_test/flutter_test.dart';
import 'package:m_kemet/core/di/service_locator.dart';
import 'package:m_kemet/core/theme/app_theme.dart';
import 'package:m_kemet/features/auth/presentation/forgot_password/forgot_password_page.dart';
import 'package:m_kemet/features/auth/presentation/shared/bloc/auth_bloc.dart';
import 'package:m_kemet/features/auth/presentation/shared/bloc/auth_event.dart';
import 'package:m_kemet/features/auth/presentation/shared/bloc/auth_state.dart';
import 'package:m_kemet/features/user_type_selection/domain/entities/user_type/user_type.dart';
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
    when(() => authBloc.forgotPassword(any())).thenAnswer((_) async {});

    sl.registerFactory<AuthBloc>(() => authBloc);
  });

  tearDown(() async => sl.reset());

  testWidgets('ForgotPasswordPage validates email and calls forgotPassword', (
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
        home: const ForgotPasswordPage(userType: UserType.jobSeeker),
      ),
    );
    await tester.pump();

    await tester.tap(find.byType(ElevatedButton));
    await tester.pump();
    verifyNever(() => authBloc.forgotPassword(any()));

    await tester.enterText(find.byType(TextFormField), 'user@kemet.com');
    await tester.tap(find.byType(ElevatedButton));
    await tester.pump();

    verify(() => authBloc.forgotPassword('user@kemet.com')).called(1);
  });
}
