import 'package:freezed_annotation/freezed_annotation.dart';

part 'company_main_event.freezed.dart';

@freezed
sealed class CompanyMainEvent with _$CompanyMainEvent {
  const factory CompanyMainEvent.tabSelected(int index) = CompanyMainTabSelected;
}
