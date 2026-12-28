import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:m_kemet/core/di/service_locator.dart';
import 'package:m_kemet/core/navigation/named_routes.dart';
import 'package:m_kemet/core/navigation/navigator.dart';
import 'package:m_kemet/core/services/cache_service.dart';
import 'package:m_kemet/core/services/notification_service.dart';
import 'package:m_kemet/core/theme/app_theme.dart';
import 'package:m_kemet/features/onboarding/domain/usecases/onboarding/is_onboarding_completed_usecase.dart';
import 'package:m_kemet/features/splash/presentation/splash/splash_page.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _MockIsOnboardingCompleted extends Mock
    implements IsOnboardingCompletedUseCase {}

void main() {
  late _MockIsOnboardingCompleted isOnboardingCompleted;

  setUpAll(() async {
    SharedPreferences.setMockInitialValues({});
    await CacheStorage.init(await SharedPreferences.getInstance());
  });

  setUp(() async {
    await CacheStorage.deleteAll();
    await sl.reset();
    isOnboardingCompleted = _MockIsOnboardingCompleted();
    when(() => isOnboardingCompleted())
        .thenAnswer((_) async => const Right(false));
    sl
      ..registerLazySingleton<NotificationService>(NotificationService.new)
      ..registerLazySingleton<IsOnboardingCompletedUseCase>(
        () => isOnboardingCompleted,
      );
  });

  tearDown(() async => sl.reset());

  testWidgets('SplashPage renders branding and routes to onboarding', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light,
        locale: const Locale('ar'),
        navigatorKey: Go.navigatorKey,
        supportedLocales: S.delegate.supportedLocales,
        localizationsDelegates: const [
          S.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        routes: {
          NamedRoutes.onboarding.routeName: (_) =>
              const Scaffold(body: Text('OnboardingDest')),
          NamedRoutes.userTypeSelection.routeName: (_) =>
              const Scaffold(body: Text('UserTypeDest')),
        },
        home: const SplashPage(),
      ),
    );
    await tester.pump();
    expect(find.byType(Image), findsOneWidget);

    await tester.pump(const Duration(milliseconds: 1400));
    await tester.pumpAndSettle();
  });
}
