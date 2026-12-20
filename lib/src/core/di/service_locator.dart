import 'package:get_it/get_it.dart';
import 'package:m_kemet/src/core/di/auth_di.dart';
import 'package:m_kemet/src/core/di/core_di.dart';
import 'package:m_kemet/src/core/di/employer_di.dart';
import 'package:m_kemet/src/core/di/job_seeker_di.dart';
import 'package:m_kemet/src/core/di/notifications_di.dart';

final sl = GetIt.instance;

Future<void> init() async => setupServiceLocator();

Future<void> setupServiceLocator() async {
  await registerCoreDependencies(sl);
  registerAuthDependencies(sl);
  registerJobSeekerDependencies(sl);
  registerEmployerDependencies(sl);
  registerNotificationsDependencies(sl);
}
