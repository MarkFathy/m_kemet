import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:m_kemet/src/core/bloc/app_bloc.dart';
import 'package:m_kemet/src/core/bloc/app_state.dart';
import 'package:m_kemet/src/core/di/service_locator.dart';
import 'package:m_kemet/src/core/extensions/context_extension.dart';
import 'package:m_kemet/src/core/navigation/named_routes.dart';
import 'package:m_kemet/src/core/navigation/navigator.dart';
import 'package:m_kemet/src/core/services/internet_connection_service.dart';
import 'package:m_kemet/src/core/services/session_manager.dart';
import 'package:m_kemet/src/core/widgets/layout/app_scaffold.dart';
import 'package:m_kemet/src/core/widgets/layout/floating_bottom_nav_bar.dart';
import 'package:m_kemet/src/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:m_kemet/src/features/job_seeker/domain/usecases/get_job_seeker_lookups_usecase.dart';
import 'package:m_kemet/src/features/job_seeker/presentation/bloc/companies_bloc.dart';
import 'package:m_kemet/src/features/job_seeker/presentation/bloc/companies_event.dart';
import 'package:m_kemet/src/features/job_seeker/presentation/bloc/job_seeker_profile_bloc.dart';
import 'package:m_kemet/src/features/job_seeker/presentation/bloc/job_seeker_profile_state.dart';
import 'package:m_kemet/src/features/job_seeker/presentation/widgets/tabs/job_seeker_companies_tab.dart';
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
  late final CompaniesBloc _companiesBloc;
  StreamSubscription<void>? _networkRestoreSubscription;
  DateTime? _lastProfileRefreshAt;

  void _refreshProfileIfStale({
    Duration minInterval = const Duration(seconds: 30),
  }) {
    final now = DateTime.now();
    final last = _lastProfileRefreshAt;
    if (last != null && now.difference(last) < minInterval) return;
    _lastProfileRefreshAt = now;
    unawaited(_profileBloc.refreshProfile());
  }

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.initialIndex.clamp(0, 2);
    _authBloc = sl<AuthBloc>();
    unawaited(_authBloc.getProfile());
    _profileBloc = sl<JobSeekerProfileBloc>();
    unawaited(_profileBloc.loadInitialData());
    _companiesBloc = sl<CompaniesBloc>()
      ..add(const CompaniesEvent.fetchRequested());
    WidgetsBinding.instance.addObserver(this);
    _networkRestoreSubscription = sl<IInternetConnectionService>()
        .connectivityRestoredStream
        .listen((_) => _reloadData());
  }

  void _reloadData() {
    if (!mounted) return;
    unawaited(_authBloc.getProfile());
    unawaited(_profileBloc.loadInitialData());
    _companiesBloc.add(const CompaniesEvent.fetchRequested(isRefresh: true));
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    unawaited(_networkRestoreSubscription?.cancel());
    unawaited(_authBloc.close());
    unawaited(_profileBloc.close());
    unawaited(_companiesBloc.close());
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState lifecycleState) {
    if (lifecycleState == AppLifecycleState.resumed) {
      _refreshProfileIfStale();
    }
  }

  @override
  Widget build(BuildContext context) => MultiBlocProvider(
    providers: [
      BlocProvider<AuthBloc>.value(value: _authBloc),
      BlocProvider<JobSeekerProfileBloc>.value(value: _profileBloc),
      BlocProvider<CompaniesBloc>.value(value: _companiesBloc),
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
        BlocListener<AppBloc, AppState>(
          listenWhen: (previous, current) => previous.locale != current.locale,
          listener: (context, state) {
            // Immediately refresh localized company & profile data when language changes
            sl<GetJobSeekerLookupsUseCase>().invalidateCache();
            _companiesBloc.add(const CompaniesEvent.fetchRequested());
            unawaited(_authBloc.getProfile());
            unawaited(_profileBloc.loadInitialData());
          },
        ),
      ],
      child: AppScaffold(
        safeTop: true,
        extendBody: true,
        backgroundColor: context.colors.surface,
        body: IndexedStack(
          index: _currentIndex,
          children: const [
            JobSeekerCompaniesTab(),
            JobSeekerProfileTab(),
            JobSeekerSettingsTab(),
          ],
        ),
        bottomNavigationBar: FloatingBottomNavBar(
          currentIndex: _currentIndex,
          onTap: (index) {
            setState(() => _currentIndex = index);
            if (index == 2) {
              // Switching to Settings tab -> refresh profile status if stale.
              _refreshProfileIfStale();
            }
          },
          items: [
            FloatingNavItem(
              icon: Icons.business_outlined,
              activeIcon: Icons.business_rounded,
              label: S.of(context).navCompanies,
            ),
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
