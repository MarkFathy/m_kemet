import 'dart:async';

import 'package:freezed_annotation/freezed_annotation.dart';

part 'company_requests_event.freezed.dart';

@freezed
sealed class CompanyRequestsEvent with _$CompanyRequestsEvent {
  const factory CompanyRequestsEvent.fetchRequested({
    @Default(false) bool isRefresh,
    Completer<void>? completion,
  }) = CompanyRequestsFetchRequested;

  const factory CompanyRequestsEvent.connectivityRestored() =
      CompanyRequestsConnectivityRestored;

  const factory CompanyRequestsEvent.sessionReset() =
      CompanyRequestsSessionReset;
}
