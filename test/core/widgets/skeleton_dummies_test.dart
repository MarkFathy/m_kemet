import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:flutter_test/flutter_test.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:m_kemet/src/core/theme/app_theme.dart';
import 'package:m_kemet/src/core/theme/color_manager.dart';
import 'package:m_kemet/src/core/widgets/skeleton/skeleton_dummies.dart';
import 'package:m_kemet/src/features/candidate_search/presentation/widgets/candidate_card.dart';
import 'package:material_ui/material_ui.dart';
import 'package:skeletonizer/skeletonizer.dart';

void main() {
  group('Skeletonizer setup & SkeletonDummies', () {
    test(
      'AppTheme.skeletonizerConfig resolves ShimmerEffect with AppColors shimmer',
      () {
        final effect = AppTheme.skeletonizerConfig.resolveEffect(
          Brightness.light,
        );
        expect(effect, isA<ShimmerEffect>());
        final shimmer = effect as ShimmerEffect;
        expect(shimmer.colors, contains(AppColors.borderGrey));
        expect(shimmer.colors, contains(AppColors.pageBg));
      },
    );

    test('candidate dummy has populated text fields and empty media URLs', () {
      const c = SkeletonDummies.candidate;
      expect(c.name, isNotEmpty);
      expect(c.profession, isNotEmpty);
      expect(c.bio, isNotEmpty);
      expect(c.photoUrl, isEmpty);
      expect(c.introVideoUrl, isEmpty);
      expect(c.videoThumbnailUrl, isEmpty);
      expect(SkeletonDummies.candidateList(), hasLength(4));
    });

    test('company dummy has opportunity and location details populated', () {
      final co = SkeletonDummies.company;
      expect(co.companyName, isNotEmpty);
      expect(co.hasOpportunityDetails, isTrue);
      expect(co.hasLocationDetails, isTrue);
      expect(SkeletonDummies.companyList(), hasLength(4));
    });

    test('contactRequest dummy has populated fields and null candidate', () {
      const req = SkeletonDummies.contactRequest;
      expect(req.name, isNotEmpty);
      expect(req.profession, isNotEmpty);
      expect(req.code, isNotEmpty);
      expect(req.candidate, isNull);
      expect(SkeletonDummies.contactRequestList(), hasLength(4));
    });

    testWidgets(
      'Skeletonizer blocks taps when enabled and allows taps when disabled',
      (tester) async {
        var tapped = false;

        Widget buildSubject({required bool enabled}) => MaterialApp(
          theme: AppTheme.light,
          locale: const Locale('en'),
          supportedLocales: S.delegate.supportedLocales,
          localizationsDelegates: const [
            S.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          home: SkeletonizerConfig(
            data: AppTheme.skeletonizerConfig,
            child: Scaffold(
              body: Skeletonizer(
                enabled: enabled,
                child: CandidateCard(
                  candidate: SkeletonDummies.candidate,
                  onViewProfile: () => tapped = true,
                  onToggleSave: () {},
                ),
              ),
            ),
          ),
        );

        await tester.pumpWidget(buildSubject(enabled: true));
        await tester.pump();
        await tester.tap(find.byType(CandidateCard), warnIfMissed: false);
        expect(tapped, isFalse);
        expect(tester.takeException(), isNull);

        await tester.pumpWidget(buildSubject(enabled: false));
        await tester.pump();
        await tester.tap(find.byType(CandidateCard));
        expect(tapped, isTrue);
        expect(tester.takeException(), isNull);
      },
    );
  });
}
