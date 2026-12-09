import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:m_kemet/src/features/company/data/models/company_contact_request_model.dart';

part 'company_requests_state.freezed.dart';

enum CompanyRequestsStatus { initial, loading, success, failure }

@freezed
abstract class CompanyRequestsState with _$CompanyRequestsState {
  const factory CompanyRequestsState({
    @Default(CompanyRequestsStatus.initial) CompanyRequestsStatus status,
    @Default(<CompanyContactRequestModel>[])
    List<CompanyContactRequestModel> requests,
    String? errorMessage,
  }) = _CompanyRequestsState;
}
