import 'dart:io';

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:flutter_test/flutter_test.dart';
import 'package:m_kemet/core/theme/app_theme.dart';
import 'package:m_kemet/core/widgets/media/crop_image_modal.dart';
import 'package:m_kemet/core/widgets/media/video_preview_modal.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:material_ui/material_ui.dart';

Widget _wrap(Widget child) => MaterialApp(
  theme: AppTheme.light,
  locale: const Locale('en'),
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
  testWidgets('CropImageModal pops cleanly with null when image file is missing', (
    tester,
  ) async {
    File? result = File('sentinel');
    final missing = File(
      '${Directory.systemTemp.path}/definitely_missing_kemet_crop_file.png',
    );

    await tester.pumpWidget(
      _wrap(
        Builder(
          builder: (context) => ElevatedButton(
            onPressed: () async {
              result = await CropImageModal.show(context, imageFile: missing);
            },
            child: const Text('Open Crop'),
          ),
        ),
      ),
    );
    await tester.pump();

    await tester.tap(find.text('Open Crop'));
    await tester.pump();
    // readAsBytes() uses real async file I/O outside FakeAsync.
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 50)),
    );
    await tester.pumpAndSettle();

    expect(find.byType(CropImageModal), findsNothing);
    expect(result, isNull);
  });

  testWidgets('VideoPreviewModal disposes cleanly with no pending timers', (
    tester,
  ) async {
    await tester.pumpWidget(_wrap(const VideoPreviewModal()));
    await tester.pump();
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump();

    expect(find.byType(VideoPreviewModal), findsNothing);
  });
}
