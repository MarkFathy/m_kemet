import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:flutter_test/flutter_test.dart';
import 'package:m_kemet/core/theme/app_theme.dart';
import 'package:m_kemet/features/job_seeker/domain/utils/arab_currencies.dart';
import 'package:m_kemet/features/job_seeker/presentation/profile/bloc/job_seeker_profile_bloc.dart';
import 'package:m_kemet/features/job_seeker/presentation/profile/bloc/job_seeker_profile_event.dart';
import 'package:m_kemet/features/job_seeker/presentation/profile/bloc/job_seeker_profile_state.dart';
import 'package:m_kemet/features/job_seeker/presentation/profile/widgets/professional_data_section.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';

class _MockProfileBloc
    extends MockBloc<JobSeekerProfileEvent, JobSeekerProfileState>
    implements JobSeekerProfileBloc {}

void main() {
  testWidgets(
    'ProfessionalDataSection preserves text, mid-string cursor, selection range, and focus across upload/hydration emissions',
    (tester) async {
      final bloc = _MockProfileBloc();
      final controller = StreamController<JobSeekerProfileState>.broadcast();
      const initial = JobSeekerProfileState(
        lookupsStatus: LoadingStatus.success,
        profileFetchStatus: LoadingStatus.success,
      );
      whenListen(bloc, controller.stream, initialState: initial);

      final professionCtrl = TextEditingController();
      final specializationCtrl = TextEditingController();
      final expCtrl = TextEditingController();
      final qualCtrl = TextEditingController();
      final langCtrl = TextEditingController();
      final skillsCtrl = TextEditingController();
      final prevExpCtrl = TextEditingController();
      final salaryCtrl = TextEditingController();
      final countriesCtrl = TextEditingController();

      addTearDown(() {
        professionCtrl.dispose();
        specializationCtrl.dispose();
        expCtrl.dispose();
        qualCtrl.dispose();
        langCtrl.dispose();
        skillsCtrl.dispose();
        prevExpCtrl.dispose();
        salaryCtrl.dispose();
        countriesCtrl.dispose();
      });

      await tester.pumpWidget(
        MaterialApp(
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
            child: Scaffold(
              body: SingleChildScrollView(
                child: ProfessionalDataSection(
                  professionController: professionCtrl,
                  specializationController: specializationCtrl,
                  experienceYearsController: expCtrl,
                  qualificationController: qualCtrl,
                  languagesController: langCtrl,
                  skillsController: skillsCtrl,
                  previousExperienceController: prevExpCtrl,
                  expectedSalaryController: salaryCtrl,
                  selectedCurrency: ArabCurrencies.egp,
                  onCurrencySelected: (_) {},
                  targetCountriesController: countriesCtrl,
                ),
              ),
            ),
          ),
        ),
      );
      await tester.pump();

      // Type into specialization, set mid-string selection range, and confirm focus.
      final specField = find.byType(EditableText).at(1);
      await tester.tap(specField);
      await tester.pump();
      await tester.enterText(specField, 'Mobile Flutter Engineer');
      specializationCtrl.selection = const TextSelection(
        baseOffset: 7,
        extentOffset: 14,
      );
      await tester.pump();

      final editableBefore = tester.widget<EditableText>(specField);
      expect(editableBefore.focusNode.hasFocus, isTrue);

      // Emit upload progress + hydrationVersion bump on the bloc.
      final next = initial.copyWith(
        cvStatus: DocumentUploadStatus.uploading,
        videoUploadProgress: 0.45,
        hydrationVersion: 2,
      );
      when(() => bloc.state).thenReturn(next);
      controller.add(next);
      await tester.runAsync(() => Future<void>.delayed(Duration.zero));
      await tester.pump();

      expect(specializationCtrl.text, 'Mobile Flutter Engineer');
      expect(
        specializationCtrl.selection,
        const TextSelection(baseOffset: 7, extentOffset: 14),
      );
      final editableAfter = tester.widget<EditableText>(specField);
      expect(editableAfter.focusNode.hasFocus, isTrue);

      await controller.close();
      await bloc.close();
    },
  );
}
