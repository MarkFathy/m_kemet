import 'package:freezed_annotation/freezed_annotation.dart';

part 'job_seeker_main_state.freezed.dart';

@freezed
abstract class JobSeekerMainState with _$JobSeekerMainState {
  const factory JobSeekerMainState({@Default(0) int currentIndex}) =
      _JobSeekerMainState;
}
