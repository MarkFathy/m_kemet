import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:flutter_test/flutter_test.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:m_kemet/src/config/themes/app_theme.dart';
import 'package:m_kemet/src/core/widgets/app_scaffold.dart';
import 'package:m_kemet/src/core/widgets/shimmer/company_card_shimmer.dart';
import 'package:m_kemet/src/core/widgets/shimmer/company_detail_shimmer.dart';
import 'package:m_kemet/src/features/auth/domain/entities/country_entity.dart';
import 'package:m_kemet/src/features/job_seeker/domain/entities/company_listing_entity.dart';
import 'package:m_kemet/src/features/job_seeker/domain/entities/profession_entity.dart';
import 'package:m_kemet/src/features/job_seeker/presentation/widgets/companies/company_card.dart';
import 'package:m_kemet/src/features/job_seeker/presentation/widgets/companies/company_detail_action_bar.dart';
import 'package:m_kemet/src/features/job_seeker/presentation/widgets/companies/company_detail_header_card.dart';
import 'package:m_kemet/src/features/job_seeker/presentation/widgets/companies/company_detail_info_card.dart';
import 'package:m_kemet/src/features/job_seeker/presentation/widgets/companies/company_detail_location_card.dart';
import 'package:material_ui/material_ui.dart';

Widget _wrapTestApp({
  required Widget child,
  Locale locale = const Locale('ar'),
  double textScale = 1.0,
}) => MaterialApp(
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
    data: MediaQuery.of(context)
        .copyWith(textScaler: TextScaler.linear(textScale)),
    child: widget!,
  ),
  home: child,
);

CompanyListingEntity _fullCompany() => CompanyListingEntity(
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

            var tapped = false;
            final full = _fullCompany();
            final sparse = _sparseCompany();

            await tester.pumpWidget(
              _wrapTestApp(
                locale: locale,
                textScale: scale,
                child: AppScaffold(
                  body: SingleChildScrollView(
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
                        const CompanyCardShimmer(),
                        const SizedBox(height: 12),
                        const CompanyDetailShimmer(),
                      ],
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

    testWidgets('tapping CompanyDetailActionBar shows coming-soon snackbar', (
      tester,
    ) async {
      await tester.pumpWidget(
        _wrapTestApp(
          child: const AppScaffold(body: Center(child: CompanyDetailActionBar())),
        ),
      );
      await tester.pump();

      await tester.tap(find.byType(ElevatedButton));
      await tester.pump();

      expect(
        find.text('سيتم تفعيل التقديم والتواصل مع الشركات قريباً'),
        findsOneWidget,
      );
    });
  });
}
