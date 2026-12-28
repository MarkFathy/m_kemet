import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:flutter_test/flutter_test.dart';
import 'package:m_kemet/core/theme/app_theme.dart';
import 'package:m_kemet/features/job_seeker/domain/entities/companies/company_listing_entity.dart';
import 'package:m_kemet/features/job_seeker/presentation/companies/bloc/companies_bloc.dart';
import 'package:m_kemet/features/job_seeker/presentation/companies/bloc/companies_event.dart';
import 'package:m_kemet/features/job_seeker/presentation/companies/bloc/companies_state.dart';
import 'package:m_kemet/features/job_seeker/presentation/companies/widgets/companies_sliver_list.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';

class _MockCompaniesBloc extends MockBloc<CompaniesEvent, CompaniesState>
    implements CompaniesBloc {}

void main() {
  testWidgets(
    'Companies totalCount selector skips rebuild on isLoadingMore/list change and rebuilds on totalCompanies change',
    (tester) async {
      final bloc = _MockCompaniesBloc();
      final controller = StreamController<CompaniesState>.broadcast();
      const initial = CompaniesState(
        status: CompaniesStatus.success,
        companies: [
          CompanyListingEntity(id: 1, companyName: 'Acme'),
        ],
        totalCompanies: 5,
      );
      whenListen(bloc, controller.stream, initialState: initial);

      var headerBuilds = 0;
      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          locale: const Locale('en'),
          supportedLocales: S.delegate.supportedLocales,
          localizationsDelegates: const [
            S.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
          ],
          home: BlocProvider<CompaniesBloc>.value(
            value: bloc,
            child: Scaffold(
              body: CustomScrollView(
                slivers: [
                  SliverToBoxAdapter(
                    child: BlocSelector<CompaniesBloc, CompaniesState, int?>(
                      selector: (s) =>
                          s.totalCompanies ??
                          (s.companies.isNotEmpty ? s.companies.length : null),
                      builder: (context, count) {
                        headerBuilds++;
                        return Text('total:$count');
                      },
                    ),
                  ),
                  CompaniesSliverList(onCompanyTap: (_) {}),
                ],
              ),
            ),
          ),
        ),
      );
      await tester.pump();

      expect(headerBuilds, 1);
      expect(find.text('total:5'), findsOneWidget);
      expect(find.text('Acme'), findsOneWidget);

      // Unrelated change: isLoadingMore toggles and companies list grows while totalCompanies stays 5.
      final nextState = initial.copyWith(
        isLoadingMore: true,
        companies: const [
          CompanyListingEntity(id: 1, companyName: 'Acme'),
          CompanyListingEntity(id: 2, companyName: 'Nile'),
        ],
      );
      when(() => bloc.state).thenReturn(nextState);
      controller.add(nextState);
      await tester.runAsync(() => Future<void>.delayed(Duration.zero));
      await tester.pump();

      // Header selector did NOT rebuild, while CompaniesSliverList DID render the new company.
      expect(headerBuilds, 1);
      expect(find.text('Nile'), findsOneWidget);

      // Positive control: changing totalCompanies DOES rebuild the header selector.
      final countChanged = nextState.copyWith(totalCompanies: 12);
      when(() => bloc.state).thenReturn(countChanged);
      controller.add(countChanged);
      await tester.runAsync(() => Future<void>.delayed(Duration.zero));
      await tester.pump();

      expect(headerBuilds, 2);
      expect(find.text('total:12'), findsOneWidget);

      await controller.close();
      await bloc.close();
    },
  );
}
