import 'package:cached_network_image/cached_network_image.dart';
import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:flutter_test/flutter_test.dart';
import 'package:m_kemet/core/error/exceptions.dart';
import 'package:m_kemet/core/network/auth_headers.dart';
import 'package:m_kemet/core/theme/app_theme.dart';
import 'package:m_kemet/core/widgets/buttons/custom_button.dart';
import 'package:m_kemet/core/widgets/display/info_chip.dart';
import 'package:m_kemet/core/widgets/display/status_badge.dart';
import 'package:m_kemet/core/widgets/feedback/app_progress_indicator.dart';
import 'package:m_kemet/core/widgets/feedback/empty_state.dart';
import 'package:m_kemet/core/widgets/feedback/network_error_widget.dart';
import 'package:m_kemet/core/widgets/inputs/default_text_field.dart';
import 'package:m_kemet/core/widgets/layout/app_upgrade_alert.dart';
import 'package:m_kemet/core/widgets/layout/floating_bottom_nav_bar.dart';
import 'package:m_kemet/core/widgets/media/cached_avatar.dart';
import 'package:m_kemet/core/widgets/media/video_thumbnail_preview.dart';
import 'package:m_kemet/core/widgets/sheets/confirm_action_bottom_sheet.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:material_ui/material_ui.dart';

Widget _wrap(Widget child) => MaterialApp(
  theme: AppTheme.light,
  locale: const Locale('ar'),
  supportedLocales: S.delegate.supportedLocales,
  localizationsDelegates: const [
    S.delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
  ],
  home: Scaffold(body: child),
);

void main() {
  group('Core Widgets', () {
    testWidgets('CustomButton fires onPressed and disables tap when isLoading', (
      tester,
    ) async {
      var taps = 0;
      await tester.pumpWidget(
        _wrap(CustomButton(text: 'Submit', onPressed: () => taps++)),
      );
      await tester.pump();
      await tester.tap(find.text('Submit'));
      expect(taps, 1);

      await tester.pumpWidget(
        _wrap(
          CustomButton(
            text: 'Submit',
            isLoading: true,
            onPressed: () => taps++,
          ),
        ),
      );
      await tester.pump();
      expect(find.byType(AppProgressIndicator), findsOneWidget);
      await tester.tap(find.byType(ElevatedButton));
      expect(taps, 1);
    });

    testWidgets('DefaultTextField accepts input and runs validator', (
      tester,
    ) async {
      final formKey = GlobalKey<FormState>();
      final controller = TextEditingController();

      await tester.pumpWidget(
        _wrap(
          Form(
            key: formKey,
            child: DefaultTextField(
              hint: 'Email',
              controller: controller,
              validator: (v) => (v == null || v.isEmpty) ? 'Required' : null,
            ),
          ),
        ),
      );
      await tester.pump();

      expect(formKey.currentState!.validate(), isFalse);
      await tester.pump();
      expect(find.text('Required'), findsOneWidget);

      await tester.enterText(find.byType(TextFormField), 'user@kemet.com');
      expect(formKey.currentState!.validate(), isTrue);
    });

    testWidgets('EmptyState renders icon, title, subtitle, and optional action', (
      tester,
    ) async {
      await tester.pumpWidget(
        _wrap(
          const EmptyState(
            icon: Icons.inbox_outlined,
            title: 'No items',
            subtitle: 'Try again later',
            action: Text('Reload'),
          ),
        ),
      );
      await tester.pump();

      expect(find.byIcon(Icons.inbox_outlined), findsOneWidget);
      expect(find.text('No items'), findsOneWidget);
      expect(find.text('Try again later'), findsOneWidget);
      expect(find.text('Reload'), findsOneWidget);
    });

    testWidgets('NetworkErrorWidget renders timeout config and invokes onRetry', (
      tester,
    ) async {
      var retried = false;
      await tester.pumpWidget(
        _wrap(
          NetworkErrorWidget(
            exception: const NetworkException(NetworkErrorKind.connectionTimeout),
            onRetry: () => retried = true,
          ),
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(seconds: 1));

      expect(find.byIcon(Icons.timer_off_rounded), findsOneWidget);
      await tester.tap(find.byIcon(Icons.refresh_rounded));
      expect(retried, isTrue);
    });

    testWidgets('showConfirmActionBottomSheet confirms and cancels cleanly', (
      tester,
    ) async {
      var confirmed = false;
      await tester.pumpWidget(
        _wrap(
          Builder(
            builder: (context) => ElevatedButton(
              onPressed: () => showConfirmActionBottomSheet(
                context,
                icon: Icons.delete,
                iconBgColor: Colors.red.shade50,
                iconColor: Colors.red,
                title: 'Delete?',
                message: 'Are you sure?',
                cancelLabel: 'Cancel',
                confirmLabel: 'Confirm',
                confirmColor: Colors.red,
                onConfirm: () => confirmed = true,
              ),
              child: const Text('Open'),
            ),
          ),
        ),
      );
      await tester.pump();

      await tester.tap(find.text('Open'));
      await tester.pumpAndSettle();

      expect(find.text('Delete?'), findsOneWidget);
      await tester.tap(find.text('Confirm'));
      await tester.pumpAndSettle();
      expect(confirmed, isTrue);
    });

    testWidgets('StatusBadge and InfoChip render labels and icons', (
      tester,
    ) async {
      await tester.pumpWidget(
        _wrap(
          const Column(
            children: [
              StatusBadge(
                label: 'Approved',
                color: Colors.green,
                bgColor: Colors.lightGreen,
              ),
              InfoChip(
                icon: Icons.location_on,
                label: 'Cairo',
                bgColor: Colors.blueGrey,
                textColor: Colors.black,
              ),
            ],
          ),
        ),
      );
      await tester.pump();

      expect(find.text('Approved'), findsOneWidget);
      expect(find.text('Cairo'), findsOneWidget);
      expect(find.byIcon(Icons.location_on), findsOneWidget);
    });

    testWidgets(
      'AppUpgradeAlert preserves AppTheme dialogTheme and textButtonTheme',
      (tester) async {
        late ThemeData capturedTheme;
        await tester.pumpWidget(
          _wrap(
            AppUpgradeAlert(
              child: Builder(
                builder: (context) {
                  capturedTheme = Theme.of(context);
                  return const SizedBox.shrink();
                },
              ),
            ),
          ),
        );
        await tester.pump();

        expect(capturedTheme.dialogTheme, AppTheme.light.dialogTheme);
        expect(capturedTheme.textButtonTheme, AppTheme.light.textButtonTheme);

        // Flush Upgrader's initialization timer so FakeAsync ends cleanly.
        await tester.pump(const Duration(seconds: 1));
      },
    );

    testWidgets('CachedAvatar wires authHeaders into CachedNetworkImage', (
      tester,
    ) async {
      const url = 'https://example.com/avatar.png';
      await tester.pumpWidget(
        _wrap(const CachedAvatar(size: 48, imageUrl: url)),
      );
      await tester.pump();

      final image = tester.widget<CachedNetworkImage>(
        find.byType(CachedNetworkImage),
      );
      expect(image.httpHeaders, isNotNull);
      expect(image.httpHeaders, equals(authHeaders(url)));
    });

    testWidgets(
      'VideoThumbnailPreview wires authHeaders into CachedNetworkImage',
      (tester) async {
        const thumbUrl = 'https://example.com/thumb.png';
        await tester.pumpWidget(
          _wrap(const VideoThumbnailPreview(thumbnailUrl: thumbUrl)),
        );
        await tester.pump();

        final image = tester.widget<CachedNetworkImage>(
          find.byType(CachedNetworkImage),
        );
        expect(image.httpHeaders, isNotNull);
        expect(image.httpHeaders, equals(authHeaders(thumbUrl)));
      },
    );

    testWidgets('FloatingBottomNavBar renders empty items without crashing', (
      tester,
    ) async {
      await tester.pumpWidget(
        _wrap(
          FloatingBottomNavBar(
            currentIndex: 0,
            onTap: (_) {},
            items: const [],
          ),
        ),
      );
      await tester.pump();

      expect(find.byType(FloatingBottomNavBar), findsOneWidget);
    });
  });
}
