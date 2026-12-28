import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:m_kemet/features/company/presentation/main/bloc/company_main_event.dart';
import 'package:m_kemet/features/company/presentation/main/bloc/company_main_state.dart';

class CompanyMainBloc extends Bloc<CompanyMainEvent, CompanyMainState> {
  CompanyMainBloc({int initialIndex = 0})
    : super(
        CompanyMainState(
          currentIndex: initialIndex.clamp(0, 3),
          visitedTabs: {initialIndex.clamp(0, 3)},
        ),
      ) {
    on<CompanyMainTabSelected>((event, emit) {
      final index = event.index.clamp(0, 3);
      emit(
        state.copyWith(
          currentIndex: index,
          visitedTabs: {...state.visitedTabs, index},
        ),
      );
    });
  }
}
