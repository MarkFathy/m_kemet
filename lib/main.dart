import 'dart:async';

import 'package:firebase_core/firebase_core.dart';
import 'package:m_kemet/app.dart';
import 'package:m_kemet/firebase_options.dart';
import 'package:m_kemet/src/config/themes/status_bar_and_orientations_theme.dart';
import 'package:m_kemet/src/core/services/notification_service.dart';
import 'package:m_kemet/src/core/services/service_locator/service_locator.dart';
import 'package:material_ui/material_ui.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  unawaited(AppStatusBarAndOrientationsTheme.setStyle());
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await init();
  runApp(const MyApp());

  // Permission prompts and FCM registration must not block the first frame.
  WidgetsBinding.instance.addPostFrameCallback((_) {
    unawaited(sl<NotificationService>().initialize());
  });
}
