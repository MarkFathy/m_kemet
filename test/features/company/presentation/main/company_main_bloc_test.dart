import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:m_kemet/features/company/presentation/main/bloc/company_main_bloc.dart';
import 'package:m_kemet/features/company/presentation/main/bloc/company_main_event.dart';
import 'package:m_kemet/features/company/presentation/main/bloc/company_main_state.dart';

void main() {
  group('CompanyMainBloc', () {
    test('clamps initialIndex into [0, 3] and marks it visited', () {
      final low = CompanyMainBloc(initialIndex: -2);
      expect(low.state.currentIndex, 0);
      expect(low.state.visitedTabs, {0});

      final high = CompanyMainBloc(initialIndex: 99);
      expect(high.state.currentIndex, 3);
      expect(high.state.visitedTabs, {3});
    });

    blocTest<CompanyMainBloc, CompanyMainState>(
      'accumulates visitedTabs and clamps selected index',
      build: CompanyMainBloc.new,
      act: (bloc) {
        bloc
          ..add(const CompanyMainEvent.tabSelected(2))
          ..add(const CompanyMainEvent.tabSelected(10));
      },
      expect: () => [
        const CompanyMainState(currentIndex: 2, visitedTabs: {0, 2}),
        const CompanyMainState(currentIndex: 3, visitedTabs: {0, 2, 3}),
      ],
    );
  });
}
