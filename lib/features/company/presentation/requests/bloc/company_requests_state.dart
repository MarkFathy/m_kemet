import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:m_kemet/features/company/domain/entities/requests/company_contact_request_entity.dart';
import 'package:m_kemet/features/company/domain/entities/shared/company_failure.dart';

part 'company_requests_state.freezed.dart';

enum CompanyRequestsStatus { initial, loading, success, failure }

@freezed
abstract class CompanyRequestsState with _$CompanyRequestsState {
  const factory CompanyRequestsState({
    @Default(CompanyRequestsStatus.initial) CompanyRequestsStatus status,
    @Default(<CompanyContactRequestEntity>[])
    List<CompanyContactRequestEntity> requests,
    CompanyFailure? failure,
  }) = _CompanyRequestsState;
}
