import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:m_kemet/src/config/res/color_manager.dart';
import 'package:m_kemet/src/core/navigation/named_routes.dart';
import 'package:m_kemet/src/core/navigation/navigator.dart';
import 'package:m_kemet/src/core/services/internet_connection_service.dart';
import 'package:m_kemet/src/core/services/service_locator/service_locator.dart';
import 'package:m_kemet/src/core/services/session_manager.dart';
import 'package:m_kemet/src/core/widgets/app_scaffold.dart';
import 'package:m_kemet/src/core/widgets/floating_bottom_nav_bar.dart';
import 'package:m_kemet/src/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:m_kemet/src/features/job_seeker/presentation/bloc/job_seeker_profile_bloc.dart';
import 'package:m_kemet/src/features/job_seeker/presentation/bloc/job_seeker_profile_state.dart';
import 'package:m_kemet/src/features/job_seeker/presentation/widgets/tabs/job_seeker_profile_tab.dart';
import 'package:m_kemet/src/features/job_seeker/presentation/widgets/tabs/job_seeker_settings_tab.dart';
import 'package:material_ui/material_ui.dart';

class JobSeekerMainScreen extends StatefulWidget {
  final int initialIndex;

  const JobSeekerMainScreen({super.key, this.initialIndex = 0});

  @override
  State<JobSeekerMainScreen> createState() => _JobSeekerMainScreenState();
}

class _JobSeekerMainScreenState extends State<JobSeekerMainScreen>
    with WidgetsBindingObserver {
  late int _currentIndex;
  late final AuthBloc _authBloc;
  late final JobSeekerProfileBloc _profileBloc;
  StreamSubscription<void>? _networkRestoreSubscription;

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.initialIndex;
    _authBloc = sl<AuthBloc>();
    unawaited(_authBloc.getProfile());
    _profileBloc = sl<JobSeekerProfileBloc>();
    unawaited(_profileBloc.loadInitialData());
    WidgetsBinding.instance.addObserver(this);
    _networkRestoreSubscription = sl<IInternetConnectionService>()
        .connectivityRestoredStream
        .listen((_) => _reloadData());
  }

  void _reloadData() {
    if (!mounted) return;
    unawaited(_authBloc.getProfile());
    unawaited(_profileBloc.loadInitialData());
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    unawaited(_networkRestoreSubscription?.cancel());
    unawaited(_authBloc.close());
    unawaited(_profileBloc.close());
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState lifecycleState) {
    if (lifecycleState == AppLifecycleState.resumed) {
      unawaited(_profileBloc.refreshProfile());
    }
  }

  @override
  Widget build(BuildContext context) => MultiBlocProvider(
    providers: [
      BlocProvider<AuthBloc>.value(value: _authBloc),
      BlocProvider<JobSeekerProfileBloc>.value(value: _profileBloc),
    ],
    child: MultiBlocListener(
      listeners: [
        BlocListener<JobSeekerProfileBloc, JobSeekerProfileState>(
          listener: (context, state) {
            if (state.profileFetchStatus == LoadingStatus.success) {
              final profile = state.profileDetail;
              if (profile != null && !profile.isFormSubmitted) {
                unawaited(SessionManager.setJobSeekerProfileCompleted(false));
                unawaited(Go.offAllNamed(NamedRoutes.jobSeekerProfileSetup));
              }
            }
          },
        ),
      ],
      child: AppScaffold(
        safeTop: true,
        extendBody: true,
        backgroundColor: AppColors.pageBg,
        body: IndexedStack(
          index: _currentIndex,
          children: const [JobSeekerProfileTab(), JobSeekerSettingsTab()],
        ),
        bottomNavigationBar: FloatingBottomNavBar(
          currentIndex: _currentIndex,
          onTap: (index) {
            setState(() => _currentIndex = index);
            if (index == 1) {
              // Switching to Settings tab -> immediately refresh profile status!
              unawaited(_profileBloc.refreshProfile());
            }
          },
          items: [
            FloatingNavItem(
              icon: Icons.person_outline_rounded,
              activeIcon: Icons.person_rounded,
              label: S.of(context).navProfile,
            ),
            FloatingNavItem(
              icon: Icons.settings_outlined,
              activeIcon: Icons.settings_rounded,
              label: S.of(context).navSettings,
            ),
          ],
        ),
      ),
    ),
  );
}
