import 'package:flutter_test/flutter_test.dart';
import 'package:m_kemet/src/core/navigation/named_routes.dart';
import 'package:m_kemet/src/core/navigation/route_generator.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets(
    'RouterGenerator handles unknown and invalid candidateDetail routes safely',
    (tester) async {
      final unknownRoute = RouterGenerator.getRoute(
        const RouteSettings(name: '/does-not-exist'),
      );
      expect(unknownRoute, isA<MaterialPageRoute<dynamic>>());

      final invalidCandidateRoute = RouterGenerator.getRoute(
        RouteSettings(name: NamedRoutes.candidateDetail.routeName),
      );
      expect(invalidCandidateRoute, isA<MaterialPageRoute<dynamic>>());

      await tester.pumpWidget(
        MaterialApp(onGenerateRoute: (_) => invalidCandidateRoute),
      );
      expect(find.text('No route defined'), findsOneWidget);
    },
  );
}
