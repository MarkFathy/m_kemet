import 'package:bloc_test/bloc_test.dart';
import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:flutter_test/flutter_test.dart';
import 'package:m_kemet/core/di/service_locator.dart';
import 'package:m_kemet/core/network/internet_connection_service.dart';
import 'package:m_kemet/core/theme/app_theme.dart';
import 'package:m_kemet/core/widgets/feedback/empty_state.dart';
import 'package:m_kemet/features/notifications/domain/entities/notifications/notification_entity.dart';
import 'package:m_kemet/features/notifications/presentation/notifications/bloc/notifications_bloc.dart';
import 'package:m_kemet/features/notifications/presentation/notifications/bloc/notifications_event.dart';
import 'package:m_kemet/features/notifications/presentation/notifications/bloc/notifications_state.dart';
import 'package:m_kemet/features/notifications/presentation/notifications/notifications_page.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';

class _MockNotificationsBloc
    extends MockBloc<NotificationsEvent, NotificationsState>
    implements NotificationsBloc {}

class _MockInternetService extends Mock implements IInternetConnectionService {}

void main() {
  late _MockNotificationsBloc bloc;
  late _MockInternetService internetService;

  setUp(() async {
    await sl.reset();
    bloc = _MockNotificationsBloc();
    internetService = _MockInternetService();
    when(() => internetService.connectivityRestoredStream)
        .thenAnswer((_) => const Stream.empty());
    when(() => bloc.close()).thenAnswer((_) async {});
    when(() => bloc.loadNotifications()).thenAnswer((_) async {});

    sl
      ..registerLazySingleton<NotificationsBloc>(() => bloc)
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

  testWidgets(
    'NotificationsPage renders empty state when notifications list is empty',
    (tester) async {
      when(() => bloc.state).thenReturn(
        const NotificationsState(status: NotificationListStatus.success),
      );
      await tester.pumpWidget(wrap(const NotificationsPage()));
      await tester.pump();
      expect(find.byType(EmptyState), findsOneWidget);
    },
  );

  testWidgets(
    'NotificationsPage renders notification list when populated',
    (tester) async {
      when(() => bloc.state).thenReturn(
        NotificationsState(
          status: NotificationListStatus.success,
          notifications: [
            NotificationEntity(
              id: '1',
              title: 'New Alert',
              body: 'Check your profile',
              createdAt: DateTime(2026),
              isRead: false,
            ),
          ],
        ),
      );
      await tester.pumpWidget(wrap(const NotificationsPage()));
      await tester.pump();
      expect(find.text('New Alert'), findsOneWidget);
    },
  );
}
