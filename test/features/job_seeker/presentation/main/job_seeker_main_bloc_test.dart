import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:m_kemet/features/job_seeker/presentation/main/bloc/job_seeker_main_bloc.dart';
import 'package:m_kemet/features/job_seeker/presentation/main/bloc/job_seeker_main_event.dart';
import 'package:m_kemet/features/job_seeker/presentation/main/bloc/job_seeker_main_state.dart';

void main() {
  test('clamps initial index to 0..2', () {
    expect(JobSeekerMainBloc(initialIndex: -3).state.currentIndex, 0);
    expect(JobSeekerMainBloc(initialIndex: 99).state.currentIndex, 2);
  });

  blocTest<JobSeekerMainBloc, JobSeekerMainState>(
    'tabSelected updates currentIndex and clamps out-of-range values',
    build: JobSeekerMainBloc.new,
    act: (bloc) => bloc
      ..add(const JobSeekerMainEvent.tabSelected(2))
      ..add(const JobSeekerMainEvent.tabSelected(10)),
    expect: () => [
      const JobSeekerMainState(currentIndex: 2),
    ],
  );
}
