import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:flutter_test/flutter_test.dart';
import 'package:m_kemet/features/candidate_search/domain/entities/shared/candidate_search_failure.dart';
import 'package:m_kemet/features/candidate_search/presentation/shared/candidate_display_mapper.dart';
import 'package:m_kemet/features/candidate_search/presentation/shared/candidate_search_l10n_mapper.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:m_kemet/shared/domain/entities/candidate_entity.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  Future<BuildContext> pumpContext(WidgetTester tester, Locale locale) async {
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

  testWidgets('CandidateSearchFailureL10n maps all variants in EN and AR', (
    tester,
  ) async {
    for (final locale in const [Locale('en'), Locale('ar')]) {
      final ctx = await pumpContext(tester, locale);
      final s = S.of(ctx);

      expect(const CandidateSearchFailure.network().isNetworkFailure, isTrue);
      expect(
        const CandidateSearchFailure.network().toLocalizedMessage(ctx),
        s.noInternetTitle,
      );
      expect(
        const CandidateSearchFailure.cancelled().toLocalizedMessage(ctx),
        '',
      );
      expect(
        const CandidateSearchFailure.notFound().toLocalizedMessage(ctx),
        s.serverErrorTitle,
      );
      expect(
        const CandidateSearchFailure.invalidResponse().toLocalizedMessage(ctx),
        s.invalidServerResponse,
      );
      expect(
        const CandidateSearchFailure.server(
          statusCode: 500,
          backendMessage: 'Custom API message',
        ).toLocalizedMessage(ctx),
        'Custom API message',
      );
      expect(
        const CandidateSearchFailure.server(
          statusCode: 500,
          backendMessage: '   ',
        ).toLocalizedMessage(ctx),
        s.serverErrorTitle,
      );
    }
  });

  testWidgets('CandidateCardDisplay and CandidateFilterDisplay format labels cleanly', (
    tester,
  ) async {
    final ctx = await pumpContext(tester, const Locale('en'));
    final s = S.of(ctx);

    const numeric = CandidateEntity(
      id: '1',
      name: 'Ali',
      profession: 'Dev',
      experienceYears: '5',
      currentCountry: 'Egypt',
      currentCountryFlag: '🇪🇬',
      isValidPassport: true,
    );
    expect(numeric.experienceText(s), '5 ${s.yearsOld}');
    expect(numeric.currentLocationLabel(s), '${s.currentLocation}: 🇪🇬 Egypt');
    expect(numeric.verificationLabel(s), s.verifiedBadge);
    expect(numeric.passportLabel(s), s.validPassport);

    const custom = CandidateEntity(
      id: '2',
      name: 'Sara',
      profession: 'QA',
      experienceYears: '5+ years',
      currentCountry: 'UAE',
      verificationBadge: 'Gold',
      passportStatusLabel: 'Expired',
    );
    expect(custom.experienceText(s), '5+ years');
    expect(custom.currentLocationLabel(s), '${s.currentLocation}: UAE');
    expect(custom.verificationLabel(s), 'Gold');
    expect(custom.passportLabel(s), 'Expired');

    expect(CandidateFilterDisplay.isAllSelection(null, s), isTrue);
    expect(CandidateFilterDisplay.isAllSelection('الكل', s), isTrue);
    expect(CandidateFilterDisplay.isAllSelection(s.allOptions, s), isTrue);
    expect(CandidateFilterDisplay.isAllSelection('Egypt', s), isFalse);
    expect(CandidateFilterDisplay.isMale('ذكر'), isTrue);
    expect(CandidateFilterDisplay.isMale('male'), isTrue);
    expect(CandidateFilterDisplay.isFemale('أنثى'), isTrue);
    expect(CandidateFilterDisplay.isFemale('female'), isTrue);
    expect(CandidateFilterDisplay.genderLabel('ذكر', s), s.male);
    expect(CandidateFilterDisplay.genderLabel('female', s), s.female);
    expect(CandidateFilterDisplay.genderLabel('other', s), 'other');
  });
}
