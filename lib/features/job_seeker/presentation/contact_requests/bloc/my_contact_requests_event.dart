import 'dart:async';

import 'package:freezed_annotation/freezed_annotation.dart';

part 'my_contact_requests_event.freezed.dart';

@freezed
sealed class MyContactRequestsEvent with _$MyContactRequestsEvent {
  const factory MyContactRequestsEvent.fetchRequested({
    @Default(false) bool isRefresh,
    Completer<void>? completion,
  }) = MyContactRequestsFetchRequested;
}
