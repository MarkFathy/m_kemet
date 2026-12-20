import 'dart:async';

sealed class CompanyRequestsEvent {
  const CompanyRequestsEvent();
}

class CompanyRequestsFetchRequested extends CompanyRequestsEvent {
  const CompanyRequestsFetchRequested({
    this.isRefresh = false,
    this.completion,
  });
  final bool isRefresh;
  final Completer<void>? completion;
}

class CompanyRequestsSessionReset extends CompanyRequestsEvent {
  const CompanyRequestsSessionReset();
}
