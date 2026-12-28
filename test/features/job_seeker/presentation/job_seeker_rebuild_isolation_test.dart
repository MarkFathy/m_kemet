import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:flutter_test/flutter_test.dart';
import 'package:m_kemet/core/theme/app_theme.dart';
import 'package:m_kemet/features/job_seeker/domain/entities/profile/candidate_profile_detail_entity.dart';
import 'package:m_kemet/features/job_seeker/presentation/profile/bloc/job_seeker_profile_bloc.dart';
import 'package:m_kemet/features/job_seeker/presentation/profile/bloc/job_seeker_profile_event.dart';
import 'package:m_kemet/features/job_seeker/presentation/profile/bloc/job_seeker_profile_state.dart';
import 'package:m_kemet/features/job_seeker/presentation/profile/widgets/intro_video_upload_card.dart';
import 'package:m_kemet/features/job_seeker/presentation/request_status/widgets/job_seeker_request_status_tile.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';

class _MockProfileBloc
    extends MockBloc<JobSeekerProfileEvent, JobSeekerProfileState>
    implements JobSeekerProfileBloc {}

Widget _wrap({
  required JobSeekerProfileBloc bloc,
  required Widget child,
}) => MaterialApp(
  theme: AppTheme.light,
  locale: const Locale('en'),
  supportedLocales: S.delegate.supportedLocales,
  localizationsDelegates: const [
    S.delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ],
  home: BlocProvider<JobSeekerProfileBloc>.value(
    value: bloc,
    child: Scaffold(body: child),
  ),
);

void main() {
  testWidgets(
    'IntroVideoUploadCard updates progress bar on videoUploadProgress ticks without rebuilding card container',
    (tester) async {
      final bloc = _MockProfileBloc();
      final controller = StreamController<JobSeekerProfileState>.broadcast();
      const initial = JobSeekerProfileState(
        videoStatus: DocumentUploadStatus.uploading,
        videoUploadProgress: 0.2,
      );
      whenListen(bloc, controller.stream, initialState: initial);

      await tester.pumpWidget(
        _wrap(bloc: bloc, child: const IntroVideoUploadCard()),
      );
      await tester.pump();

      final barBefore = tester.widget<LinearProgressIndicator>(
        find.byType(LinearProgressIndicator),
      );
      expect(barBefore.value, 0.2);

      // Keep a reference to the outer card Container element to verify it is NOT replaced/rebuilt.
      final outerContainerElement = tester.element(
        find.descendant(
          of: find.byType(IntroVideoUploadCard),
          matching: find.byType(Container).first,
        ),
      );

      final ticked = initial.copyWith(videoUploadProgress: 0.75);
      when(() => bloc.state).thenReturn(ticked);
      controller.add(ticked);
      await tester.runAsync(() => Future<void>.delayed(Duration.zero));
      await tester.pump();

      final barAfter = tester.widget<LinearProgressIndicator>(
        find.byType(LinearProgressIndicator),
      );
      expect(barAfter.value, 0.75);
      expect(
        tester.element(
          find.descendant(
            of: find.byType(IntroVideoUploadCard),
            matching: find.byType(Container).first,
          ),
        ),
        same(outerContainerElement),
      );

      await controller.close();
      await bloc.close();
    },
  );

  testWidgets(
    'JobSeekerRequestStatusTile ignores unrelated state changes and updates when profileDetail.status changes',
    (tester) async {
      final bloc = _MockProfileBloc();
      final controller = StreamController<JobSeekerProfileState>.broadcast();
      const initial = JobSeekerProfileState(
        profileDetail: CandidateProfileDetailEntity(id: 1, status: 'pending'),
      );
      whenListen(bloc, controller.stream, initialState: initial);

      await tester.pumpWidget(
        _wrap(bloc: bloc, child: const JobSeekerRequestStatusTile()),
      );
      await tester.pump();

      expect(find.byIcon(Icons.hourglass_top_rounded), findsOneWidget);

      // Unrelated changes: upload progress & languages.
      final unrelated = initial.copyWith(
        videoUploadProgress: 0.6,
        languages: const ['Arabic'],
      );
      when(() => bloc.state).thenReturn(unrelated);
      controller.add(unrelated);
      await tester.runAsync(() => Future<void>.delayed(Duration.zero));
      await tester.pump();
      expect(find.byIcon(Icons.hourglass_top_rounded), findsOneWidget);

      // Positive control: status changes to approved -> icon switches.
      final approved = unrelated.copyWith(
        profileDetail: const CandidateProfileDetailEntity(
          id: 1,
          status: 'approved',
        ),
      );
      when(() => bloc.state).thenReturn(approved);
      controller.add(approved);
      await tester.runAsync(() => Future<void>.delayed(Duration.zero));
      await tester.pump();
      expect(find.byIcon(Icons.check_circle_rounded), findsOneWidget);

      await controller.close();
      await bloc.close();
    },
  );
}
