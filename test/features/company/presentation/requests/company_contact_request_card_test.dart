import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:flutter_test/flutter_test.dart';
import 'package:m_kemet/core/theme/app_theme.dart';
import 'package:m_kemet/features/company/domain/entities/requests/company_contact_request_entity.dart';
import 'package:m_kemet/features/company/presentation/requests/widgets/company_contact_request_card.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets(
    'CompanyContactRequestCard renders without ParentDataWidget exception',
    (tester) async {
      const request = CompanyContactRequestEntity(
        id: 1,
        code: '#REQ-2026-0001',
        name: 'Ahmed Hassan',
        profession: 'Flutter Engineer',
        requestDate: '2026-12-28',
        status: 'pending',
        statusLabel: 'Pending',
      );

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          locale: const Locale('en'),
          supportedLocales: S.delegate.supportedLocales,
          localizationsDelegates: const [
            S.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          home: const Scaffold(
            body: CompanyContactRequestCard(request: request),
          ),
        ),
      );
      await tester.pump();

      expect(tester.takeException(), isNull);
      expect(find.text('Ahmed Hassan'), findsOneWidget);
      expect(find.text('#REQ-2026-0001'), findsOneWidget);
    },
  );
}
