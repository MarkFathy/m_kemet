import 'package:bloc_test/bloc_test.dart';
import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:flutter_test/flutter_test.dart';
import 'package:m_kemet/core/di/service_locator.dart';
import 'package:m_kemet/core/theme/app_theme.dart';
import 'package:m_kemet/features/auth/presentation/shared/widgets/auth_switch_prompt.dart';
import 'package:m_kemet/features/job_seeker/presentation/profile/widgets/job_seeker_profile_header.dart';
import 'package:m_kemet/features/notifications/presentation/notifications/bloc/notifications_bloc.dart';
import 'package:m_kemet/features/notifications/presentation/notifications/bloc/notifications_event.dart';
import 'package:m_kemet/features/notifications/presentation/notifications/bloc/notifications_state.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';

class _MockNotificationsBloc
    extends MockBloc<NotificationsEvent, NotificationsState>
    implements NotificationsBloc {}

Widget _wrapCompactArabic(Widget child, {double textScale = 1.5}) => MaterialApp(
  theme: AppTheme.light,
  locale: const Locale('ar'),
  supportedLocales: S.delegate.supportedLocales,
  localizationsDelegates: const [
    S.delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
  ],
  builder: (context, widget) => MediaQuery(
    data: MediaQuery.of(context).copyWith(
      textScaler: TextScaler.linear(textScale),
    ),
    child: widget!,
  ),
  home: Scaffold(
    body: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: child,
    ),
  ),
);

void main() {
  testWidgets(
    'AuthSwitchPrompt does not overflow at 320px width and 1.5x Arabic text scale',
    (tester) async {
      tester.view.physicalSize = const Size(320, 640);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      await tester.pumpWidget(
        _wrapCompactArabic(
          AuthSwitchPrompt(
            promptText: 'ليس لديك حساب بالفعل على منصة إم كيميت؟',
            actionText: 'أنشئ حساباً جديداً الآن',
            onAction: () {},
          ),
        ),
      );
      await tester.pump();

      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'JobSeekerProfileHeader does not overflow at 320px width and 1.5x Arabic text scale',
    (tester) async {
      await sl.reset();
      addTearDown(sl.reset);

      final notificationsBloc = _MockNotificationsBloc();
      when(() => notificationsBloc.state).thenReturn(const NotificationsState());
      when(notificationsBloc.loadNotifications).thenAnswer((_) async {});
      when(notificationsBloc.loadNotificationStatus).thenAnswer((_) async {});
      when(notificationsBloc.close).thenAnswer((_) async {});
      sl.registerLazySingleton<NotificationsBloc>(() => notificationsBloc);

      tester.view.physicalSize = const Size(320, 640);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      await tester.pumpWidget(
        BlocProvider<NotificationsBloc>.value(
          value: notificationsBloc,
          child: _wrapCompactArabic(const JobSeekerProfileHeader()),
        ),
      );
      await tester.pump();

      expect(tester.takeException(), isNull);
    },
  );
}
