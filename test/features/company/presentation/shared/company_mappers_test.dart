import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:flutter_test/flutter_test.dart';
import 'package:m_kemet/features/company/domain/entities/requests/company_contact_request_entity.dart';
import 'package:m_kemet/features/company/domain/entities/shared/company_failure.dart';
import 'package:m_kemet/features/company/presentation/shared/company_display_mapper.dart';
import 'package:m_kemet/features/company/presentation/shared/company_l10n_mapper.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:m_kemet/shared/domain/entities/candidate_entity.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  Future<BuildContext> pumpLocalizedContext(
    WidgetTester tester, {
    Locale locale = const Locale('en'),
  }) async {
    late BuildContext captured;
    await tester.pumpWidget(
      MaterialApp(
        locale: locale,
        supportedLocales: S.delegate.supportedLocales,
        localizationsDelegates: const [
          S.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        home: Builder(
          builder: (context) {
            captured = context;
            return const SizedBox.shrink();
          },
        ),
      ),
    );
    await tester.pump();
    return captured;
  }

  testWidgets('CompanyFailureL10n maps all failure variants', (tester) async {
    final context = await pumpLocalizedContext(tester);
    final s = S.of(context);

    expect(const CompanyFailure.network().isNetworkFailure, isTrue);
    expect(
      const CompanyFailure.network().toLocalizedMessage(context),
      s.noInternetTitle,
    );
    expect(
      const CompanyFailure.cancelled().toLocalizedMessage(context),
      '',
    );
    expect(
      const CompanyFailure.invalidResponse().toLocalizedMessage(context),
      s.invalidServerResponse,
    );
    expect(
      const CompanyFailure.server(backendMessage: 'Custom msg')
          .toLocalizedMessage(context),
      'Custom msg',
    );
    expect(
      const CompanyFailure.server().toLocalizedMessage(context),
      s.serverErrorTitle,
    );
  });

  testWidgets('company_display_mapper formats codes, dates, badges, gender', (
    tester,
  ) async {
    final context = await pumpLocalizedContext(tester);
    final s = S.of(context);

    const approved = CompanyContactRequestEntity(
      id: 7,
      name: 'Omar',
      profession: 'Welder',
      status: 'approved',
      statusLabel: '',
      createdAt: '2026-05-10T08:00:00Z',
    );

    expect(approved.displayCode, '#7');
    expect(approved.displayDate, '2026-05-10');
    expect(approved.badgeKind, ContactRequestBadgeKind.approved);
    expect(approved.localizedStatusLabel(context), s.statusApproved);

    const candidate = CandidateEntity(
      id: '1',
      name: 'Ali',
      profession: 'Driver',
      experienceYears: '5',
      gender: 'ذكر',
    );
    expect(candidate.localizedExperience(context), '5 ${s.yearsOld}');
    expect(candidate.localizedGender(context), s.male);
  });
}
