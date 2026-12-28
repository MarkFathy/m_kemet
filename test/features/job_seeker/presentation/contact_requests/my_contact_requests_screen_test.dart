import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:m_kemet/core/di/service_locator.dart';
import 'package:m_kemet/core/network/internet_connection_service.dart';
import 'package:m_kemet/core/theme/app_theme.dart';
import 'package:m_kemet/core/widgets/feedback/empty_state.dart';
import 'package:m_kemet/features/job_seeker/domain/entities/contact_requests/contact_request_entity.dart';
import 'package:m_kemet/features/job_seeker/domain/usecases/contact_requests/get_my_contact_requests_usecase.dart';
import 'package:m_kemet/features/job_seeker/presentation/contact_requests/bloc/my_contact_requests_bloc.dart';
import 'package:m_kemet/features/job_seeker/presentation/contact_requests/my_contact_requests_page.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';

class _MockGetRequests extends Mock implements GetMyContactRequestsUseCase {}

class _MockInternetService extends Mock implements IInternetConnectionService {}

void main() {
  late _MockGetRequests useCase;
  late _MockInternetService internetService;

  setUp(() async {
    await sl.reset();
    useCase = _MockGetRequests();
    internetService = _MockInternetService();
    when(() => internetService.connectivityRestoredStream)
        .thenAnswer((_) => const Stream.empty());

    sl
      ..registerLazySingleton<GetMyContactRequestsUseCase>(() => useCase)
      ..registerLazySingleton<IInternetConnectionService>(() => internetService)
      ..registerFactory(
        () => MyContactRequestsBloc(
          getMyContactRequestsUseCase: sl(),
          internetConnectionService: sl(),
        ),
      );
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

  testWidgets('MyContactRequestsPage shows EmptyState when empty', (
    tester,
  ) async {
    when(() => useCase()).thenAnswer((_) async => const Right([]));
    await tester.pumpWidget(wrap(const MyContactRequestsPage()));
    await tester.pumpAndSettle();
    expect(find.byType(EmptyState), findsOneWidget);
  });

  testWidgets('MyContactRequestsPage renders requests when loaded', (
    tester,
  ) async {
    when(() => useCase()).thenAnswer(
      (_) async => const Right([
        ContactRequestEntity(
          id: 1,
          employerName: 'Delta Corp',
          status: 'pending',
        ),
      ]),
    );
    await tester.pumpWidget(wrap(const MyContactRequestsPage()));
    await tester.pumpAndSettle();
    expect(find.text('Delta Corp'), findsOneWidget);
  });
}
