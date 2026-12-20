import 'package:flutter_test/flutter_test.dart';
import 'package:m_kemet/src/core/navigation/navigator.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('Go.back() does not pop the root route when canPop is false', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        navigatorKey: Go.navigatorKey,
        home: const Scaffold(body: Text('Root')),
      ),
    );

    expect(Go.canPop, isFalse);
    Go.back();
    await tester.pumpAndSettle();

    expect(find.text('Root'), findsOneWidget);
  });
}
