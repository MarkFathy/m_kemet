import 'package:cached_network_image/cached_network_image.dart';
import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:flutter_test/flutter_test.dart';
import 'package:m_kemet/features/candidate_search/presentation/search/widgets/candidate_card.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:m_kemet/shared/domain/entities/candidate_entity.dart';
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

  testWidgets(
    'verified badge sits right next to short candidate name without flex gap',
    (tester) async {
      tester.view.physicalSize = const Size(400, 800);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      const candidate = CandidateEntity(
        id: '3',
        name: 'محمود',
        profession: 'فني',
        isVerified: true,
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

      final nameFinder = find.text('محمود');
      final nameRect = tester.getRect(nameFinder);
      final badgeRect = tester.getRect(find.byIcon(Icons.verified_rounded));
      // Expanded(flex: 2) stretches the short name box across 2/3 of the row.
      expect(nameRect.width, lessThan(120.0));
      // In RTL, the verified badge sits immediately to the left of the name.
      expect(nameRect.left - badgeRect.right, lessThanOrEqualTo(16.0));
      expect(nameRect.left - badgeRect.right, greaterThanOrEqualTo(0.0));
    },
  );

  testWidgets(
    'long candidate name and verified badge render without overflow on 320px',
    (tester) async {
      tester.view.physicalSize = const Size(320, 800);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      const candidate = CandidateEntity(
        id: '4',
        name: 'عبد الرحمن محمد محمود إبراهيم حسن الشاذلي الدسوقي الإسكندراني',
        profession: 'مهندس برمجيات',
        isVerified: true,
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

      expect(tester.takeException(), isNull);
    },
  );
}
