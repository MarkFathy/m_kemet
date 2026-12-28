import 'package:bloc_test/bloc_test.dart';
import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:flutter_test/flutter_test.dart';
import 'package:m_kemet/core/bloc/app_bloc.dart';
import 'package:m_kemet/core/bloc/app_event.dart';
import 'package:m_kemet/core/bloc/app_state.dart';
import 'package:m_kemet/core/di/service_locator.dart';
import 'package:m_kemet/core/network/internet_connection_service.dart';
import 'package:m_kemet/core/theme/app_theme.dart';
import 'package:m_kemet/core/widgets/layout/floating_bottom_nav_bar.dart';
import 'package:m_kemet/features/auth/presentation/shared/bloc/auth_bloc.dart';
import 'package:m_kemet/features/auth/presentation/shared/bloc/auth_event.dart';
import 'package:m_kemet/features/auth/presentation/shared/bloc/auth_state.dart';
import 'package:m_kemet/features/job_seeker/presentation/companies/bloc/companies_bloc.dart';
import 'package:m_kemet/features/job_seeker/presentation/companies/bloc/companies_event.dart';
import 'package:m_kemet/features/job_seeker/presentation/companies/bloc/companies_state.dart';
import 'package:m_kemet/features/job_seeker/presentation/main/bloc/job_seeker_main_bloc.dart';
import 'package:m_kemet/features/job_seeker/presentation/main/job_seeker_main_page.dart';
import 'package:m_kemet/features/job_seeker/presentation/profile/bloc/job_seeker_profile_bloc.dart';
import 'package:m_kemet/features/job_seeker/presentation/profile/bloc/job_seeker_profile_event.dart';
import 'package:m_kemet/features/job_seeker/presentation/profile/bloc/job_seeker_profile_state.dart';
import 'package:m_kemet/features/notifications/presentation/notifications/bloc/notifications_bloc.dart';
import 'package:m_kemet/features/notifications/presentation/notifications/bloc/notifications_event.dart';
import 'package:m_kemet/features/notifications/presentation/notifications/bloc/notifications_state.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';

class _MockAuthBloc extends MockBloc<AuthEvent, AuthState>
    implements AuthBloc {}

class _MockProfileBloc
    extends MockBloc<JobSeekerProfileEvent, JobSeekerProfileState>
    implements JobSeekerProfileBloc {}

class _MockCompaniesBloc extends MockBloc<CompaniesEvent, CompaniesState>
    implements CompaniesBloc {}

class _MockNotificationsBloc
    extends MockBloc<NotificationsEvent, NotificationsState>
    implements NotificationsBloc {}

class _MockAppBloc extends MockBloc<AppEvent, AppState> implements AppBloc {}

class _MockInternetService extends Mock implements IInternetConnectionService {}

void main() {
  late _MockAuthBloc authBloc;
  late _MockProfileBloc profileBloc;
  late _MockCompaniesBloc companiesBloc;
  late _MockNotificationsBloc notificationsBloc;
  late _MockAppBloc appBloc;
  late _MockInternetService internetService;

  setUpAll(() {
    registerFallbackValue(const CompaniesEvent.fetchRequested());
  });

  setUp(() async {
    await sl.reset();
    authBloc = _MockAuthBloc();
    profileBloc = _MockProfileBloc();
    companiesBloc = _MockCompaniesBloc();
    notificationsBloc = _MockNotificationsBloc();
    appBloc = _MockAppBloc();
    internetService = _MockInternetService();

    when(() => authBloc.close()).thenAnswer((_) async {});
    when(() => authBloc.state).thenReturn(const AuthState());
    when(() => authBloc.getProfile()).thenAnswer((_) async {});

    when(() => profileBloc.close()).thenAnswer((_) async {});
    when(() => profileBloc.state).thenReturn(const JobSeekerProfileState());

    when(() => companiesBloc.close()).thenAnswer((_) async {});
    when(() => companiesBloc.state).thenReturn(const CompaniesState());

    when(() => notificationsBloc.close()).thenAnswer((_) async {});
    when(() => notificationsBloc.state).thenReturn(const NotificationsState());
    when(() => notificationsBloc.loadNotifications()).thenAnswer((_) async {});
    when(() => notificationsBloc.loadNotificationStatus())
        .thenAnswer((_) async {});

    when(() => appBloc.close()).thenAnswer((_) async {});
    when(() => appBloc.state).thenReturn(const AppState(locale: Locale('ar')));

    when(() => internetService.connectivityRestoredStream)
        .thenAnswer((_) => const Stream.empty());

    sl
      ..registerFactoryParam<JobSeekerMainBloc, int, void>(
        (initialIndex, _) => JobSeekerMainBloc(initialIndex: initialIndex),
      )
      ..registerFactory<AuthBloc>(() => authBloc)
      ..registerFactory<JobSeekerProfileBloc>(() => profileBloc)
      ..registerFactory<CompaniesBloc>(() => companiesBloc)
      ..registerLazySingleton<NotificationsBloc>(() => notificationsBloc)
      ..registerLazySingleton<AppBloc>(() => appBloc)
      ..registerLazySingleton<IInternetConnectionService>(() => internetService);
  });

  tearDown(() async => sl.reset());

  testWidgets('JobSeekerMainPage mounts with bottom nav and switches tabs', (
    tester,
  ) async {
    await tester.pumpWidget(
      BlocProvider<AppBloc>.value(
        value: appBloc,
        child: MaterialApp(
          theme: AppTheme.light,
          locale: const Locale('ar'),
          supportedLocales: S.delegate.supportedLocales,
          localizationsDelegates: const [
            S.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          home: const JobSeekerMainPage(),
        ),
      ),
    );
    await tester.pump();

    expect(find.byType(FloatingBottomNavBar), findsOneWidget);

    final safeArea = tester.widget<SafeArea>(
      find.ancestor(
        of: find.byType(FloatingBottomNavBar),
        matching: find.byType(SafeArea),
      ).first,
    );
    expect(safeArea.top, isFalse);

    final tickerModes = tester
        .widgetList<TickerMode>(
          find.descendant(
            of: find.byType(IndexedStack),
            matching: find.byType(TickerMode, skipOffstage: false),
            skipOffstage: false,
          ),
        )
        .toList();
    expect(tickerModes.length, 3);
    expect(tickerModes[0].enabled, isTrue);
    expect(tickerModes[1].enabled, isFalse);
    expect(tickerModes[2].enabled, isFalse);
  });
}
