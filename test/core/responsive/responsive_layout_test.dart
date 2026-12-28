import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:flutter_test/flutter_test.dart';
import 'package:m_kemet/core/theme/app_theme.dart';
import 'package:m_kemet/core/theme/responsive.dart';
import 'package:m_kemet/core/widgets/buttons/custom_button.dart';
import 'package:m_kemet/core/widgets/display/profile_detail_row.dart';
import 'package:m_kemet/core/widgets/display/setting_action_tile.dart';
import 'package:m_kemet/core/widgets/display/status_badge.dart';
import 'package:m_kemet/core/widgets/inputs/custom_pin_input.dart';
import 'package:m_kemet/core/widgets/inputs/default_text_field.dart';
import 'package:m_kemet/core/widgets/layout/floating_bottom_nav_bar.dart';
import 'package:m_kemet/features/candidate_search/presentation/search/widgets/candidate_card.dart';
import 'package:m_kemet/features/company/presentation/candidate_detail/widgets/candidate_detail_summary_card.dart';
import 'package:m_kemet/features/company/presentation/candidate_detail/widgets/candidate_qualifications_card.dart';
import 'package:m_kemet/features/job_seeker/presentation/request_status/widgets/approved_status_card.dart';
import 'package:m_kemet/features/job_seeker/presentation/request_status/widgets/pending_status_card.dart';
import 'package:m_kemet/features/job_seeker/presentation/request_status/widgets/rejected_status_card.dart';
import 'package:m_kemet/features/notifications/domain/entities/notifications/notification_entity.dart';
import 'package:m_kemet/features/notifications/presentation/notifications/widgets/notification_card.dart';
import 'package:m_kemet/features/notifications/presentation/notifications/widgets/notification_detail_bottom_sheet.dart';
import 'package:m_kemet/features/user_type_selection/presentation/selection/widgets/user_type_option_card.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:m_kemet/shared/domain/entities/candidate_entity.dart';
import 'package:m_kemet/shared/presentation/skeleton_dummies.dart';
import 'package:material_ui/material_ui.dart';
import 'package:skeletonizer/skeletonizer.dart';

const _viewportMatrix = <String, Size>{
  'compact_phone_320x568': Size(320, 568),
  'small_phone_360x800': Size(360, 800),
  'standard_phone_390x844': Size(390, 844),
  'large_phone_430x932': Size(430, 932),
  'landscape_phone_667x375': Size(667, 375),
  'compact_tablet_600x960': Size(600, 960),
  'tablet_768x1024': Size(768, 1024),
  'landscape_tablet_1024x768': Size(1024, 768),
  'expanded_1280x800': Size(1280, 800),
};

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

CandidateEntity _sampleCandidate() => const CandidateEntity(
  id: '1',
  name: 'أحمد محمد عبد الله',
  profession: 'مهندس برمجيات أول',
  experienceYears: '5 سنوات',
  currentCountry: 'مصر',
  currentCountryFlag: '🇪🇬',
  targetCountries: 'السعودية، الإمارات',
  isValidPassport: true,
  passportStatusLabel: 'جواز سفر ساري',
  isVerified: true,
  verificationBadge: 'موثق',
  gender: 'ذكر',
  age: 29,
  expectedSalary: '7000 - 12000',
  bio: 'مهندس برمجيات بخبرة واسعة في تطوير تطبيقات الهاتف المحمول.',
);

NotificationEntity _sampleNotification() => NotificationEntity(
  id: '1',
  title: 'تم تحديث حالة طلبك بنجاح',
  body: 'يمكنك الآن مراجعة تفاصيل الطلب والتواصل مع الشركات المهتمة.',
  type: 'approval',
  isRead: false,
  createdAt: DateTime(2026),
  timeAgo: 'منذ 5 دقائق',
  actionRoute: 'contact_requests',
);

void main() {
  group('Responsive breakpoints', () {
    test('maps viewport widths to expected WindowSizeClass', () {
      expect(Responsive.sizeClassForWidth(320), WindowSizeClass.compactPhone);
      expect(Responsive.sizeClassForWidth(359), WindowSizeClass.compactPhone);
      expect(Responsive.sizeClassForWidth(360), WindowSizeClass.standardPhone);
      expect(Responsive.sizeClassForWidth(599), WindowSizeClass.standardPhone);
      expect(Responsive.sizeClassForWidth(600), WindowSizeClass.tablet);
      expect(Responsive.sizeClassForWidth(839), WindowSizeClass.tablet);
      expect(Responsive.sizeClassForWidth(840), WindowSizeClass.expanded);
      expect(Responsive.sizeClassForWidth(1280), WindowSizeClass.expanded);
    });

    test('adapts scaffold horizontal padding and grid columns', () {
      expect(Responsive.scaffoldHorizontalPadding(320), 8.0);
      expect(Responsive.scaffoldHorizontalPadding(390), 12.0);
      expect(Responsive.scaffoldHorizontalPadding(768), 24.0);
      expect(Responsive.scaffoldHorizontalPadding(1280), 32.0);

      expect(Responsive.gridColumnsForWidth(390), 1);
      expect(Responsive.gridColumnsForWidth(768), 2);
      expect(Responsive.gridColumnsForWidth(1280), 3);
    });

    test('exposes canonical breakpoint and max-width constants', () {
      expect(Responsive.compactPhoneMax, 360.0);
      expect(Responsive.standardPhoneMax, 600.0);
      expect(Responsive.tabletMax, 840.0);
      expect(Responsive.formMaxWidth, 540.0);
      expect(Responsive.contentMaxWidth, 720.0);
    });

    test('computes contentHorizontalPadding across viewports and max widths', () {
      expect(Responsive.contentHorizontalPadding(320), 8.0);
      expect(Responsive.contentHorizontalPadding(390), 12.0);
      expect(Responsive.contentHorizontalPadding(768), 24.0);
      expect(Responsive.contentHorizontalPadding(1280), 280.0);
      expect(
        Responsive.contentHorizontalPadding(
          1280,
          maxWidth: Responsive.formMaxWidth,
        ),
        370.0,
      );
    });
  });

  group('Responsive UI matrix (viewports, RTL/LTR, text scale)', () {
    for (final entry in _viewportMatrix.entries) {
      testWidgets('renders core components cleanly on ${entry.key}', (
        tester,
      ) async {
        tester.view.physicalSize = entry.value;
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.reset);

        await tester.pumpWidget(
          _wrapTestApp(
            child: Scaffold(
              bottomNavigationBar: SafeArea(
                top: false,
                child: FloatingBottomNavBar(
                currentIndex: 0,
                onTap: (_) {},
                items: const [
                  FloatingNavItem(icon: Icons.search_rounded, label: 'البحث'),
                  FloatingNavItem(
                    icon: Icons.assignment_outlined,
                    label: 'الطلبات',
                  ),
                  FloatingNavItem(
                    icon: Icons.person_outline_rounded,
                    label: 'حسابي',
                  ),
                  FloatingNavItem(
                    icon: Icons.settings_outlined,
                    label: 'الإعدادات',
                  ),
                ],
              ),
            ),
              body: SafeArea(
                child: ResponsiveConstrainedBox(
                  child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const CustomPinInput(autofocus: false),
                    const SizedBox(height: 12),
                    const DefaultTextField(
                      label: 'رقم الهاتف',
                      hint: 'أدخل رقم الهاتف',
                      enableShake: false,
                    ),
                    const SizedBox(height: 12),
                    CustomButton(text: 'المتابعة', onPressed: () {}),
                    const SizedBox(height: 12),
                    const StatusBadge(
                      label: 'قيد المراجعة',
                      color: Color(0xFFD97706),
                      bgColor: Color(0xFFFEF3C7),
                    ),
                    const SizedBox(height: 12),
                    const ProfileDetailRow(
                      icon: Icons.phone_outlined,
                      iconColor: Color(0xFF073B62),
                      bgColor: Color(0xFFEFF6FF),
                      label: 'رقم الهاتف',
                      value: '+20 100 123 4567',
                    ),
                    const SizedBox(height: 12),
                    SettingActionTile(
                      icon: Icons.bookmark_border_rounded,
                      iconBgColor: const Color(0xFFFEF3C7),
                      iconColor: const Color(0xFFD97706),
                      title: 'المرشحون المحفوظون',
                      subtitle: 'عرض قائمة المرشحين المحفوظين لاحقاً',
                      onTap: () {},
                    ),
                    const SizedBox(height: 12),
                    UserTypeOptionCard(
                      isSelected: true,
                      onTap: () {},
                      iconWidget: const Icon(
                        Icons.person_search_rounded,
                        size: 24,
                      ),
                      title: 'باحث عن عمل',
                      description: 'أنشئ ملفك المهني وتواصل مع الشركات',
                      features: const [
                        'إنشاء ملف احترافي متكامل',
                        'متابعة حالة طلبك لحظة بلحظة',
                      ],
                    ),
                    const SizedBox(height: 12),
                    CandidateCard(
                      candidate: _sampleCandidate(),
                      onViewProfile: () {},
                      onToggleSave: () {},
                    ),
                    const SizedBox(height: 12),
                    NotificationCard(
                      notification: _sampleNotification(),
                      onTap: () {},
                    ),
                    const SizedBox(height: 12),
                    const PendingStatusCard(requestId: 42),
                    const SizedBox(height: 12),
                    const ApprovedStatusCard(),
                    const SizedBox(height: 12),
                    const RejectedStatusCard(),
                    const SizedBox(height: 12),
                    Skeletonizer(
                      child: CandidateCard(
                        candidate: SkeletonDummies.candidate,
                        onViewProfile: () {},
                        onToggleSave: () {},
                      ),
                    ),
                    const SizedBox(height: 12),
                    const Skeletonizer(
                      child: Column(
                        children: [
                          CandidateDetailSummaryCard(
                            candidate: SkeletonDummies.candidate,
                          ),
                          SizedBox(height: 12),
                          CandidateQualificationsCard(
                            candidate: SkeletonDummies.candidate,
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
      });
    }

    for (final scale in [1.3, 2.0]) {
      for (final locale in [const Locale('ar'), const Locale('en')]) {
        testWidgets(
          'handles ${scale}x text scale in ${locale.languageCode} on compact 320x568',
          (tester) async {
            tester.view.physicalSize = const Size(320, 568);
            tester.view.devicePixelRatio = 1.0;
            addTearDown(tester.view.reset);

            await tester.pumpWidget(
              _wrapTestApp(
                locale: locale,
                textScale: scale,
                child: Scaffold(
                  bottomNavigationBar: SafeArea(
                    top: false,
                    child: FloatingBottomNavBar(
                    currentIndex: 0,
                    onTap: (_) {},
                    items: const [
                      FloatingNavItem(
                        icon: Icons.search_rounded,
                        label: 'Search',
                      ),
                      FloatingNavItem(
                        icon: Icons.assignment_outlined,
                        label: 'Requests',
                      ),
                      FloatingNavItem(
                        icon: Icons.person_outline_rounded,
                        label: 'Profile',
                      ),
                      FloatingNavItem(
                        icon: Icons.settings_outlined,
                        label: 'Settings',
                      ),
                    ],
                  ),
                ),
                  body: SafeArea(
                    child: ResponsiveConstrainedBox(
                      child: SingleChildScrollView(
                    child: Column(
                      children: [
                        const CustomPinInput(autofocus: false),
                        const SizedBox(height: 12),
                        CustomButton(
                          text: 'Continue to Next Step',
                          onPressed: () {},
                        ),
                        const SizedBox(height: 12),
                        CandidateCard(
                          candidate: _sampleCandidate(),
                          onViewProfile: () {},
                          onToggleSave: () {},
                        ),
                        const SizedBox(height: 12),
                        const PendingStatusCard(requestId: 101),
                        const SizedBox(height: 12),
                        NotificationDetailBottomSheet(
                          notification: _sampleNotification(),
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
          },
        );
      }
    }

    testWidgets(
      'ResponsiveConstrainedBox constrains body width on tablet/expanded screens',
      (tester) async {
        tester.view.physicalSize = const Size(1280, 800);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.reset);

        const key = Key('constrained_body');
        await tester.pumpWidget(
          _wrapTestApp(
            child: const Scaffold(
              body: SafeArea(
                child: ResponsiveConstrainedBox(
                  child: SizedBox(key: key, width: double.infinity, height: 100),
                ),
              ),
            ),
          ),
        );
        await tester.pump();

        final boxWidth = tester.getSize(find.byKey(key)).width;
        expect(boxWidth, lessThanOrEqualTo(Responsive.contentMaxWidth));
        expect(tester.takeException(), isNull);
      },
    );
  });
}
