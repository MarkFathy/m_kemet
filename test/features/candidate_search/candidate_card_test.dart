import 'package:cached_network_image/cached_network_image.dart';
import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:flutter_test/flutter_test.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:m_kemet/src/features/candidate_search/presentation/widgets/candidate_card.dart';
import 'package:m_kemet/src/features/company/domain/entities/candidate_entity.dart';
import 'package:material_ui/material_ui.dart';

Widget _wrap(Widget child) => MaterialApp(
  locale: const Locale('ar'),
  localizationsDelegates: const [
    S.delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
  ],
  supportedLocales: S.delegate.supportedLocales,
  home: Scaffold(body: child),
);

void main() {
  testWidgets(
    'CandidateCard uses Clip.none on Material and renders no ClipOval',
    (tester) async {
      const candidate = CandidateEntity(
        id: '1',
        name: 'ماجد هاني',
        profession: 'نقاش',
        experienceYears: '5',
        currentCountry: 'مصر',
        currentCountryFlag: '🇪🇬',
        targetCountries: 'السعودية',
        isValidPassport: true,
        isVerified: true,
        photoUrl: 'https://example.com/avatar.jpg',
      );

      await tester.pumpWidget(
        _wrap(
          CandidateCard(
            candidate: candidate,
            onViewProfile: () {},
            onToggleSave: () {},
          ),
        ),
      );
      await tester.pump();

      final material = tester.widget<Material>(
        find.descendant(
          of: find.byType(CandidateCard),
          matching: find.byType(Material),
        ).first,
      );
      expect(material.clipBehavior, Clip.none);
      expect(find.byType(ClipOval), findsNothing);

      final image = tester.widget<CachedNetworkImage>(
        find.byType(CachedNetworkImage),
      );
      expect(image.fadeInDuration, Duration.zero);
      expect(image.fadeOutDuration, Duration.zero);
      expect(image.placeholderFadeInDuration, Duration.zero);
      expect(image.memCacheWidth, 156);
      expect(image.memCacheHeight, 156);
    },
  );

  testWidgets(
    'CandidateCard renders circular person fallback when photoUrl is empty',
    (tester) async {
      const candidate = CandidateEntity(
        id: '2',
        name: 'أحمد علي',
        profession: 'كهربائي',
      );

      await tester.pumpWidget(
        _wrap(
          CandidateCard(
            candidate: candidate,
            onViewProfile: () {},
            onToggleSave: () {},
          ),
        ),
      );
      await tester.pump();

      expect(find.byType(CachedNetworkImage), findsNothing);
      expect(find.byType(ClipOval), findsNothing);
      expect(find.byIcon(Icons.person_rounded), findsOneWidget);
    },
  );
}
