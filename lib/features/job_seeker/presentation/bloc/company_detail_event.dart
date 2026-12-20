import 'dart:async';

import 'package:freezed_annotation/freezed_annotation.dart';

part 'company_detail_event.freezed.dart';

@freezed
sealed class CompanyDetailEvent with _$CompanyDetailEvent {
  const factory CompanyDetailEvent.fetchRequested({
    @Default(false) bool isRefresh,
    Completer<void>? completion,
  }) = CompanyDetailFetchRequested;

  const factory CompanyDetailEvent.applyRequested({String? notes}) =
      CompanyDetailApplyRequested;
}
