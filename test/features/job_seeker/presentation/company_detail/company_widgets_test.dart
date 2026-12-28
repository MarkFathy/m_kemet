import 'package:bloc_test/bloc_test.dart';
import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:flutter_test/flutter_test.dart';
import 'package:m_kemet/core/theme/app_theme.dart';
import 'package:m_kemet/core/theme/responsive.dart';
import 'package:m_kemet/features/job_seeker/domain/entities/companies/company_listing_entity.dart';
import 'package:m_kemet/features/job_seeker/presentation/companies/widgets/company_card.dart';
import 'package:m_kemet/features/job_seeker/presentation/company_detail/bloc/company_detail_bloc.dart';
import 'package:m_kemet/features/job_seeker/presentation/company_detail/bloc/company_detail_event.dart';
import 'package:m_kemet/features/job_seeker/presentation/company_detail/bloc/company_detail_state.dart';
import 'package:m_kemet/features/job_seeker/presentation/company_detail/widgets/company_detail_action_bar.dart';
import 'package:m_kemet/features/job_seeker/presentation/company_detail/widgets/company_detail_header_card.dart';
import 'package:m_kemet/features/job_seeker/presentation/company_detail/widgets/company_detail_info_card.dart';
import 'package:m_kemet/features/job_seeker/presentation/company_detail/widgets/company_detail_location_card.dart';
import 'package:m_kemet/features/job_seeker/presentation/shared/job_seeker_skeleton_dummies.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:m_kemet/shared/domain/entities/country_entity.dart';
import 'package:m_kemet/shared/domain/entities/profession_entity.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';
import 'package:skeletonizer/skeletonizer.dart';

class _MockCompanyDetailBloc
    extends MockBloc<CompanyDetailEvent, CompanyDetailState>
    implements CompanyDetailBloc {}

Widget _wrapTestApp({
  required Widget child,
  CompanyDetailBloc? detailBloc,
  Locale locale = const Locale('ar'),
  double textScale = 1.0,
}) {
  final content = detailBloc != null
      ? BlocProvider<CompanyDetailBloc>.value(value: detailBloc, child: child)
      : child;
  return MaterialApp(
    theme: AppTheme.light,
    locale: locale,
    supportedLocales: S.delegate.supportedLocales,
    localizationsDelegates: const [
      S.delegate,
      GlobalMaterialLocalizations.delegate,
      GlobalWidgetsLocalizations.delegate,
      GlobalCupertinoLocalizations.delegate,
    ],
    builder: (context, widget) => MediaQuery(
      data: MediaQuery.of(
        context,
      ).copyWith(textScaler: TextScaler.linear(textScale)),
      child: widget!,
    ),
    home: content,
  );
}

CompanyListingEntity _fullCompany({bool hasApplied = false}) =>
    CompanyListingEntity(
      id: 64,
      companyName: 'شركة أم كميت للتوظيف الدولي',
      industry: 'الرعاية الصحية والخدمات الطبية',
      professionId: 2,
      profession: const ProfessionEntity(
        id: 2,
        name: 'طبيب عام',
        category: 'الرعاية الصحية والطب',
      ),
      salary: '5000.00',
      age: '30',
      countryId: 2,
      country: const CountryEntity(
        id: 2,
        name: 'المملكة العربية السعودية',
        code: 'SA',
        flag: '🇸🇦',
      ),
      city: 'الرياض',
      address: 'شارع العليا، برج المملكة',
      createdAt: DateTime(2026, 12, 9),
      hasApplied: hasApplied,
    );

CompanyListingEntity _sparseCompany() => CompanyListingEntity(
  id: 63,
  userId: 400,
  companyName: 'teck core',
  createdAt: DateTime(2026, 12, 9),
);

void main() {
  group('Company widgets responsive & interaction tests', () {
    for (final locale in [const Locale('ar'), const Locale('en')]) {
      for (final scale in [1.0, 2.0]) {
        testWidgets(
          'renders full & sparse company cards and detail sections cleanly at ${scale}x in ${locale.languageCode} on 320x568',
          (tester) async {
            tester.view.physicalSize = const Size(320, 568);
            tester.view.devicePixelRatio = 1.0;
            addTearDown(tester.view.reset);

            final detailBloc = _MockCompanyDetailBloc();
            final full = _fullCompany();
            final sparse = _sparseCompany();
            when(() => detailBloc.state).thenReturn(
              CompanyDetailState(
                companyId: full.id,
                company: full,
                status: CompanyDetailStatus.success,
              ),
            );

            var tapped = false;

            await tester.pumpWidget(
              _wrapTestApp(
                locale: locale,
                textScale: scale,
                detailBloc: detailBloc,
                child: Scaffold(
                  body: SafeArea(
                    child: ResponsiveConstrainedBox(
                      child: SingleChildScrollView(
                    child: Column(
                      children: [
                        CompanyCard(company: full, onTap: () => tapped = true),
                        const SizedBox(height: 12),
                        CompanyCard(company: sparse, onTap: () {}),
                        const SizedBox(height: 12),
                        CompanyDetailHeaderCard(company: full),
                        const SizedBox(height: 12),
                        CompanyDetailInfoCard(company: full),
                        const SizedBox(height: 12),
                        CompanyDetailLocationCard(company: full),
                        const SizedBox(height: 12),
                        CompanyDetailInfoCard(company: sparse),
                        CompanyDetailLocationCard(company: sparse),
                        const SizedBox(height: 12),
                        const CompanyDetailActionBar(),
                        const SizedBox(height: 12),
                        Skeletonizer(
                          child: CompanyCard(
                            company: JobSeekerSkeletonDummies.company,
                            onTap: () {},
                          ),
                        ),
                        const SizedBox(height: 12),
                        Skeletonizer(
                          child: Column(
                            children: [
                              CompanyDetailHeaderCard(
                                company: JobSeekerSkeletonDummies.company,
                              ),
                              const SizedBox(height: 12),
                              CompanyDetailInfoCard(
                                company: JobSeekerSkeletonDummies.company,
                              ),
                              const SizedBox(height: 12),
                              CompanyDetailLocationCard(
                                company: JobSeekerSkeletonDummies.company,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            ),
            );
            await tester.pump();

            expect(tester.takeException(), isNull);
            expect(find.text(full.companyName), findsAtLeastNWidgets(1));
            expect(find.text(sparse.companyName), findsOneWidget);

            await tester.tap(find.byType(CompanyCard).first);
            expect(tapped, isTrue);
          },
        );
      }
    }

    testWidgets(
      'CompanyDetailActionBar hides apply button and shows notice when canApply is false',
      (tester) async {
        final detailBloc = _MockCompanyDetailBloc();
        when(() => detailBloc.state).thenReturn(
          CompanyDetailState(
            companyId: 64,
            company: _fullCompany(),
            status: CompanyDetailStatus.success,
            candidateApprovalStatus: 'pending',
          ),
        );

        await tester.pumpWidget(
          _wrapTestApp(
            locale: const Locale('en'),
            detailBloc: detailBloc,
            child: const Scaffold(
              body: SafeArea(
                child: ResponsiveConstrainedBox(
                  child: Center(child: CompanyDetailActionBar()),
                ),
              ),
            ),
          ),
        );
        await tester.pump();

        expect(find.byType(ElevatedButton), findsNothing);
        expect(find.text('Cannot Apply Yet'), findsOneWidget);
      },
    );

    testWidgets(
      'CompanyDetailActionBar opens apply sheet when canApply is true and taps button',
      (tester) async {
        final detailBloc = _MockCompanyDetailBloc();
        when(() => detailBloc.state).thenReturn(
          CompanyDetailState(
            companyId: 64,
            company: _fullCompany(),
            status: CompanyDetailStatus.success,
            canApply: true,
            candidateApprovalStatus: 'approved',
          ),
        );

        await tester.pumpWidget(
          _wrapTestApp(
            locale: const Locale('en'),
            detailBloc: detailBloc,
            child: const Scaffold(
              body: SafeArea(
                child: ResponsiveConstrainedBox(
                  child: Center(child: CompanyDetailActionBar()),
                ),
              ),
            ),
          ),
        );
        await tester.pump();

        expect(find.text('Send My Details / Apply'), findsOneWidget);
        await tester.tap(find.byType(ElevatedButton));
        await tester.pumpAndSettle();

        expect(find.text('Send Your Approved Details'), findsOneWidget);
      },
    );
  });
}
