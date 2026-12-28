import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:m_kemet/features/job_seeker/domain/entities/contact_requests/contact_request_entity.dart';
import 'package:m_kemet/features/job_seeker/domain/entities/shared/job_seeker_failure.dart';

part 'my_contact_requests_state.freezed.dart';

enum MyContactRequestsStatus { initial, loading, success, failure }

@freezed
abstract class MyContactRequestsState with _$MyContactRequestsState {
  const factory MyContactRequestsState({
    @Default(MyContactRequestsStatus.initial) MyContactRequestsStatus status,
    @Default(<ContactRequestEntity>[]) List<ContactRequestEntity> requests,
    JobSeekerFailure? failure,
  }) = _MyContactRequestsState;
}
