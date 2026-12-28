import 'package:freezed_annotation/freezed_annotation.dart';

part 'job_seeker_main_event.freezed.dart';

@freezed
sealed class JobSeekerMainEvent with _$JobSeekerMainEvent {
  const factory JobSeekerMainEvent.tabSelected(int index) =
      JobSeekerMainTabSelected;
}
