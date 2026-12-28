import 'package:flutter_test/flutter_test.dart';
import 'package:m_kemet/core/widgets/layout/app_resume_listener.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets(
    'AppResumeListener invokes onResume only on AppLifecycleState.resumed',
    (tester) async {
      var resumeCount = 0;

      await tester.pumpWidget(
        MaterialApp(
          home: AppResumeListener(
            onResume: () => resumeCount++,
            child: const SizedBox.shrink(),
          ),
        ),
      );

      // Follow Flutter's valid AppLifecycleListener transition graph:
      // resumed -> inactive -> hidden -> paused -> hidden -> inactive -> resumed
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.hidden);
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.paused);
      expect(resumeCount, 0);

      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.hidden);
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
      expect(resumeCount, 0);

      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
      expect(resumeCount, 1);

      // Unmount and verify listener is disposed cleanly.
      await tester.pumpWidget(const SizedBox.shrink());
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.hidden);
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.paused);
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.hidden);
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
      expect(resumeCount, 1);
    },
  );
}
