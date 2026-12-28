import 'dart:async';

import 'package:freezed_annotation/freezed_annotation.dart';

part 'request_status_event.freezed.dart';

@freezed
sealed class RequestStatusEvent with _$RequestStatusEvent {
  const factory RequestStatusEvent.fetchRequested({
    Completer<void>? completion,
  }) = RequestStatusFetchRequested;

  const factory RequestStatusEvent.resubmitRequested() =
      RequestStatusResubmitRequested;
}
