import 'package:flutter_test/flutter_test.dart';
import 'package:m_kemet/core/theme/app_theme.dart';
import 'package:m_kemet/core/widgets/layout/responsive_card_sliver_list.dart';
import 'package:material_ui/material_ui.dart';
import 'package:skeletonizer/skeletonizer.dart';

Widget _wrap({
  required double width,
  required Widget sliver,
}) => MaterialApp(
  theme: AppTheme.light,
  home: MediaQuery(
    data: MediaQueryData(size: Size(width, 800)),
    child: Scaffold(
      body: CustomScrollView(slivers: [sliver]),
    ),
  ),
);

void main() {
  group('ResponsiveCardSliverList', () {
    testWidgets('renders single-column layout on phone widths', (tester) async {
      await tester.pumpWidget(
        _wrap(
          width: 400,
          sliver: ResponsiveCardSliverList<String>(
            items: const ['A', 'B', 'C'],
            itemBuilder: (_, item, _) => Text(item),
          ),
        ),
      );

      expect(find.byType(Row), findsNothing);
      expect(find.text('A'), findsOneWidget);
      expect(find.text('B'), findsOneWidget);
      expect(find.text('C'), findsOneWidget);
    });

    testWidgets('renders two-column rows on tablet widths', (tester) async {
      await tester.pumpWidget(
        _wrap(
          width: 700,
          sliver: ResponsiveCardSliverList<String>(
            items: const ['A', 'B', 'C'],
            itemBuilder: (_, item, _) => Text(item),
          ),
        ),
      );

      expect(find.byType(Row), findsNWidgets(2));
      expect(find.text('A'), findsOneWidget);
      expect(find.text('B'), findsOneWidget);
      expect(find.text('C'), findsOneWidget);
    });

    testWidgets('wraps rows in RepaintBoundary + Skeletonizer when loading', (
      tester,
    ) async {
      await tester.pumpWidget(
        _wrap(
          width: 400,
          sliver: ResponsiveCardSliverList<String>(
            items: const ['A', 'B'],
            isLoading: true,
            itemBuilder: (_, item, _) => Text(item),
          ),
        ),
      );

      expect(
        find.byWidgetPredicate(
          (w) => w is RepaintBoundary && w.child is Skeletonizer,
        ),
        findsNWidgets(2),
      );
    });

    testWidgets('renders loading footer when isLoadingMore is true', (
      tester,
    ) async {
      await tester.pumpWidget(
        _wrap(
          width: 400,
          sliver: ResponsiveCardSliverList<String>(
            items: const ['A'],
            isLoadingMore: true,
            itemBuilder: (_, item, _) => Text(item),
          ),
        ),
      );

      expect(find.byType(CircularProgressIndicator), findsOneWidget);
    });
  });
}
