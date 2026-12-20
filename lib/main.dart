import 'dart:async';

import 'package:firebase_core/firebase_core.dart';
import 'package:m_kemet/app.dart';
import 'package:m_kemet/core/di/service_locator.dart';
import 'package:m_kemet/core/network/api_endpoints.dart';
import 'package:m_kemet/core/services/notification_service.dart';
import 'package:m_kemet/core/theme/status_bar_and_orientations_theme.dart';
import 'package:m_kemet/firebase_options.dart';
import 'package:material_ui/material_ui.dart';

void main() async {
  if (ApiEndpoints.baseUrl.isEmpty) {
    throw StateError(
      'BASE_URL is missing. Run with --dart-define-from-file=.env',
    );
  }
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
