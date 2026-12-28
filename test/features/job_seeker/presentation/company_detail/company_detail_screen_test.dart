import 'package:bloc_test/bloc_test.dart';
import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:flutter_test/flutter_test.dart';
import 'package:m_kemet/core/di/service_locator.dart';
import 'package:m_kemet/core/network/internet_connection_service.dart';
import 'package:m_kemet/core/theme/app_theme.dart';
import 'package:m_kemet/core/widgets/feedback/network_error_widget.dart';
import 'package:m_kemet/features/job_seeker/domain/entities/companies/company_listing_entity.dart';
import 'package:m_kemet/features/job_seeker/domain/entities/shared/job_seeker_failure.dart';
import 'package:m_kemet/features/job_seeker/presentation/company_detail/bloc/company_detail_bloc.dart';
import 'package:m_kemet/features/job_seeker/presentation/company_detail/bloc/company_detail_event.dart';
import 'package:m_kemet/features/job_seeker/presentation/company_detail/bloc/company_detail_state.dart';
import 'package:m_kemet/features/job_seeker/presentation/company_detail/company_detail_page.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';

class _MockCompanyDetailBloc
    extends MockBloc<CompanyDetailEvent, CompanyDetailState>
    implements CompanyDetailBloc {}

class _MockInternetService extends Mock implements IInternetConnectionService {}

void main() {
  late _MockCompanyDetailBloc bloc;
  late _MockInternetService internetService;

  const company = CompanyListingEntity(
    id: 7,
    companyName: 'Nile Engineering',
    industry: 'Construction',
  );

  setUp(() async {
    await sl.reset();
    bloc = _MockCompanyDetailBloc();
    internetService = _MockInternetService();
    when(() => internetService.connectivityRestoredStream)
        .thenAnswer((_) => const Stream.empty());
    when(() => bloc.close()).thenAnswer((_) async {});
    when(() => bloc.fetchDetail(isRefresh: any(named: 'isRefresh')))
        .thenAnswer((_) async {});

    sl
      ..registerFactoryParam<CompanyDetailBloc, int, CompanyListingEntity?>(
        (_, _) => bloc,
      )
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

  testWidgets('CompanyDetailPage shows company details on success', (
    tester,
  ) async {
    when(() => bloc.state).thenReturn(
      const CompanyDetailState(
        companyId: 7,
        company: company,
        status: CompanyDetailStatus.success,
        canApply: true,
      ),
    );

    await tester.pumpWidget(wrap(CompanyDetailPage(company: company)));
    await tester.pump();
    expect(find.text('Nile Engineering'), findsOneWidget);
  });

  testWidgets('CompanyDetailPage shows NetworkErrorWidget on failure', (
    tester,
  ) async {
    when(() => bloc.state).thenReturn(
      const CompanyDetailState(
        companyId: 7,
        status: CompanyDetailStatus.failure,
        failure: JobSeekerFailure.network(),
      ),
    );

    await tester.pumpWidget(wrap(const CompanyDetailPage.byId(companyId: 7)));
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    expect(find.byType(NetworkErrorWidget), findsOneWidget);
  });
}
