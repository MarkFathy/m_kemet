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
import 'package:m_kemet/core/theme/app_theme.dart';
import 'package:m_kemet/core/widgets/feedback/network_error_widget.dart';
import 'package:m_kemet/features/auth/presentation/shared/bloc/auth_bloc.dart';
import 'package:m_kemet/features/auth/presentation/shared/bloc/auth_event.dart';
import 'package:m_kemet/features/auth/presentation/shared/bloc/auth_state.dart';
import 'package:m_kemet/features/job_seeker/domain/entities/shared/job_seeker_failure.dart';
import 'package:m_kemet/features/job_seeker/presentation/profile/bloc/job_seeker_profile_bloc.dart';
import 'package:m_kemet/features/job_seeker/presentation/profile/bloc/job_seeker_profile_event.dart';
import 'package:m_kemet/features/job_seeker/presentation/profile/bloc/job_seeker_profile_state.dart';
import 'package:m_kemet/features/job_seeker/presentation/profile/job_seeker_profile_setup_page.dart';
import 'package:m_kemet/features/job_seeker/presentation/profile/widgets/profile_completion_gauge_card.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';

class _MockProfileBloc
    extends MockBloc<JobSeekerProfileEvent, JobSeekerProfileState>
    implements JobSeekerProfileBloc {}

class _MockAuthBloc extends MockBloc<AuthEvent, AuthState>
    implements AuthBloc {}

class _MockAppBloc extends MockBloc<AppEvent, AppState> implements AppBloc {}

void main() {
  late _MockProfileBloc profileBloc;
  late _MockAuthBloc authBloc;
  late _MockAppBloc appBloc;

  setUp(() async {
    await sl.reset();
    profileBloc = _MockProfileBloc();
    authBloc = _MockAuthBloc();
    appBloc = _MockAppBloc();

    when(() => profileBloc.close()).thenAnswer((_) async {});
    when(() => authBloc.close()).thenAnswer((_) async {});
    when(() => authBloc.state).thenReturn(const AuthState());
    when(() => appBloc.close()).thenAnswer((_) async {});
    when(() => appBloc.state).thenReturn(const AppState(locale: Locale('ar')));

    sl
      ..registerFactory<JobSeekerProfileBloc>(() => profileBloc)
      ..registerFactory<AuthBloc>(() => authBloc)
      ..registerLazySingleton<AppBloc>(() => appBloc);
  });

  tearDown(() async => sl.reset());

  Widget wrap(Widget child) => BlocProvider<AppBloc>.value(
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
      home: child,
    ),
  );

  testWidgets('JobSeekerProfileSetupPage renders completion gauge on success', (
    tester,
  ) async {
    when(() => profileBloc.state).thenReturn(
      const JobSeekerProfileState(lookupsStatus: LoadingStatus.success),
    );
    await tester.pumpWidget(wrap(const JobSeekerProfileSetupPage()));
    await tester.pump();
    await tester.pump(const Duration(seconds: 2));
    expect(find.byType(ProfileCompletionGaugeCard), findsOneWidget);
  });

  testWidgets('JobSeekerProfileSetupPage renders NetworkErrorWidget on failure', (
    tester,
  ) async {
    when(() => profileBloc.state).thenReturn(
      const JobSeekerProfileState(
        lookupsStatus: LoadingStatus.failure,
        failure: JobSeekerFailure.network(),
      ),
    );
    await tester.pumpWidget(wrap(const JobSeekerProfileSetupPage()));
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    expect(find.byType(NetworkErrorWidget), findsOneWidget);
  });
}
