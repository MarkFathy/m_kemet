import 'package:freezed_annotation/freezed_annotation.dart';

part 'company_main_state.freezed.dart';

@freezed
abstract class CompanyMainState with _$CompanyMainState {
  const factory CompanyMainState({
    @Default(0) int currentIndex,
    @Default(<int>{0}) Set<int> visitedTabs,
  }) = _CompanyMainState;
}
