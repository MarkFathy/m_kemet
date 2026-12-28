import 'package:material_ui/material_ui.dart';

/// Invokes [onResume] whenever the app returns to [AppLifecycleState.resumed].
class AppResumeListener extends StatefulWidget {
  final VoidCallback onResume;
  final Widget child;

  const AppResumeListener({
    required this.onResume,
    required this.child,
    super.key,
  });

  @override
  State<AppResumeListener> createState() => _AppResumeListenerState();
}

class _AppResumeListenerState extends State<AppResumeListener> {
  late final AppLifecycleListener _listener;

  @override
  void initState() {
    super.initState();
    _listener = AppLifecycleListener(onResume: () => widget.onResume());
  }

  @override
  void dispose() {
    _listener.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
