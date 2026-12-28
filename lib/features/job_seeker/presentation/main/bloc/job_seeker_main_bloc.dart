import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:m_kemet/features/job_seeker/presentation/main/bloc/job_seeker_main_event.dart';
import 'package:m_kemet/features/job_seeker/presentation/main/bloc/job_seeker_main_state.dart';

class JobSeekerMainBloc
    extends Bloc<JobSeekerMainEvent, JobSeekerMainState> {
  JobSeekerMainBloc({int initialIndex = 0})
    : super(JobSeekerMainState(currentIndex: initialIndex.clamp(0, 2))) {
    on<JobSeekerMainTabSelected>(
      (event, emit) =>
          emit(state.copyWith(currentIndex: event.index.clamp(0, 2))),
    );
  }
}
