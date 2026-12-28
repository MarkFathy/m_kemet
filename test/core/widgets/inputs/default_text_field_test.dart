import 'package:flutter_test/flutter_test.dart';
import 'package:m_kemet/core/theme/app_theme.dart';
import 'package:m_kemet/core/widgets/inputs/default_text_field.dart';
import 'package:material_ui/material_ui.dart';

Widget _wrap(Widget child) => MaterialApp(
  theme: AppTheme.light,
  home: Scaffold(body: child),
);

void main() {
  group('DefaultTextField', () {
    testWidgets(
      'unlabeled field without padding omits extra Column and Padding wrappers',
      (tester) async {
        await tester.pumpWidget(_wrap(const DefaultTextField(hint: 'Search')));

        expect(
          find.descendant(
            of: find.byType(DefaultTextField),
            matching: find.byType(Column),
          ),
          findsNothing,
        );
        expect(find.byType(TextFormField), findsOneWidget);
      },
    );

    testWidgets('labeled field renders label and TextFormField', (
      tester,
    ) async {
      await tester.pumpWidget(
        _wrap(const DefaultTextField(label: 'Email', hint: 'you@example.com')),
      );

      expect(find.text('Email'), findsOneWidget);
      expect(find.byType(TextFormField), findsOneWidget);
    });

    testWidgets('shake lazily creates controller and animates without error', (
      tester,
    ) async {
      final fieldKey = GlobalKey<DefaultTextFieldState>();

      await tester.pumpWidget(
        _wrap(DefaultTextField(key: fieldKey, hint: 'Code')),
      );

      fieldKey.currentState!.shake();
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 200));
      await tester.pump(const Duration(milliseconds: 300));

      expect(tester.takeException(), isNull);
    });
  });
}
