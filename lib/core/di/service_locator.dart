import 'package:get_it/get_it.dart';
import 'package:m_kemet/core/di/auth_di.dart';
import 'package:m_kemet/core/di/company_di.dart';
import 'package:m_kemet/core/di/core_di.dart';
import 'package:m_kemet/core/di/job_seeker_di.dart';
import 'package:m_kemet/core/di/notifications_di.dart';

final sl = GetIt.instance;

Future<void> init() async => setupServiceLocator();

Future<void> setupServiceLocator() async {
  await registerCoreDependencies(sl);
  registerAuthDependencies(sl);
  registerJobSeekerDependencies(sl);
  registerCompanyDependencies(sl);
  registerNotificationsDependencies(sl);
}
