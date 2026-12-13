import 'dart:async';

import 'package:freezed_annotation/freezed_annotation.dart';

part 'companies_event.freezed.dart';

@freezed
sealed class CompaniesEvent with _$CompaniesEvent {
  const factory CompaniesEvent.fetchRequested({
    @Default(false) bool isRefresh,
    Completer<void>? completion,
  }) = CompaniesFetchRequested;

  const factory CompaniesEvent.loadMoreRequested() = CompaniesLoadMoreRequested;

  const factory CompaniesEvent.companyAppliedMarked(int companyId) =
      CompaniesCompanyAppliedMarked;
}
