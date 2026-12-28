import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:m_kemet/core/bloc/app_bloc.dart';
import 'package:m_kemet/core/bloc/app_state.dart';
import 'package:m_kemet/core/di/service_locator.dart';
import 'package:m_kemet/core/extensions/context_extension.dart';
import 'package:m_kemet/core/navigation/named_routes.dart';
import 'package:m_kemet/core/navigation/navigator.dart';
import 'package:m_kemet/core/services/session_manager.dart';
import 'package:m_kemet/core/theme/responsive.dart';
import 'package:m_kemet/core/theme/status_bar_and_orientations_theme.dart';
import 'package:m_kemet/core/widgets/layout/app_resume_listener.dart';
import 'package:m_kemet/core/widgets/layout/floating_bottom_nav_bar.dart';
import 'package:m_kemet/core/widgets/layout/internet_restore_listener.dart';
import 'package:m_kemet/features/auth/presentation/shared/bloc/auth_bloc.dart';
import 'package:m_kemet/features/job_seeker/presentation/companies/bloc/companies_bloc.dart';
import 'package:m_kemet/features/job_seeker/presentation/companies/bloc/companies_event.dart';
import 'package:m_kemet/features/job_seeker/presentation/companies/job_seeker_companies_tab.dart';
import 'package:m_kemet/features/job_seeker/presentation/main/bloc/job_seeker_main_bloc.dart';
import 'package:m_kemet/features/job_seeker/presentation/main/bloc/job_seeker_main_event.dart';
import 'package:m_kemet/features/job_seeker/presentation/main/bloc/job_seeker_main_state.dart';
import 'package:m_kemet/features/job_seeker/presentation/profile/bloc/job_seeker_profile_bloc.dart';
import 'package:m_kemet/features/job_seeker/presentation/profile/bloc/job_seeker_profile_event.dart';
import 'package:m_kemet/features/job_seeker/presentation/profile/bloc/job_seeker_profile_state.dart';
import 'package:m_kemet/features/job_seeker/presentation/profile/job_seeker_profile_tab.dart';
import 'package:m_kemet/features/job_seeker/presentation/settings/job_seeker_settings_tab.dart';
import 'package:m_kemet/features/notifications/presentation/notifications/bloc/notifications_bloc.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:material_ui/material_ui.dart';

class JobSeekerMainPage extends StatelessWidget {
  final int initialIndex;

  const JobSeekerMainPage({super.key, this.initialIndex = 0});

  @override
  Widget build(BuildContext context) {
    final profileBloc = sl<JobSeekerProfileBloc>()
      ..add(const JobSeekerProfileEvent.initialLoadRequested());
    final notificationsBloc = sl<NotificationsBloc>()
      ..loadNotificationStatus();

    return MultiBlocProvider(
      providers: [
        BlocProvider<JobSeekerMainBloc>(
          create: (_) => sl<JobSeekerMainBloc>(param1: initialIndex),
        ),
        BlocProvider<AuthBloc>(
          create: (_) {
            final authBloc = sl<AuthBloc>();
            unawaited(authBloc.getProfile());
            return authBloc;
          },
        ),
        // Shared lazy singleton owned by DI — never close on dispose.
        BlocProvider<JobSeekerProfileBloc>.value(value: profileBloc),
        BlocProvider<CompaniesBloc>(
          create: (_) =>
              sl<CompaniesBloc>()..add(const CompaniesEvent.fetchRequested()),
        ),
        // Shared lazy singleton owned by DI — never close on dispose.
        BlocProvider<NotificationsBloc>.value(value: notificationsBloc),
      ],
      child: const _JobSeekerMainView(),
    );
  }
}

class _JobSeekerMainView extends StatefulWidget {
  const _JobSeekerMainView();

  @override
  State<_JobSeekerMainView> createState() => _JobSeekerMainViewState();
}

class _JobSeekerMainViewState extends State<_JobSeekerMainView>
    with InternetRestoreListener {
  @override
  void initState() {
    super.initState();
    // CompaniesBloc & JobSeekerProfileBloc subscribe to connectivity internally;
    // keep AuthBloc profile refresh parity here.
    listenForInternetRestore(() {
      if (!mounted) return;
      unawaited(context.read<AuthBloc>().getProfile());
    });
  }

  @override
  Widget build(BuildContext context) {
    final horizontalPadding = Responsive.contentHorizontalPadding(
      MediaQuery.sizeOf(context).width,
    );

    return AppResumeListener(
      onResume: () => context.read<JobSeekerProfileBloc>().add(
        const JobSeekerProfileEvent.refreshRequested(),
      ),
      child: MultiBlocListener(
        listeners: [
          BlocListener<JobSeekerProfileBloc, JobSeekerProfileState>(
            listenWhen: (previous, current) =>
                previous.profileFetchStatus != current.profileFetchStatus ||
                previous.profileDetail != current.profileDetail,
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
            listenWhen: (previous, current) =>
                previous.locale != current.locale,
            listener: (context, _) {
              context.read<CompaniesBloc>().add(
                const CompaniesEvent.fetchRequested(),
              );
              unawaited(context.read<AuthBloc>().getProfile());
              context.read<JobSeekerProfileBloc>().add(
                const JobSeekerProfileEvent.localeChanged(),
              );
            },
          ),
        ],
        child: AnnotatedRegion<SystemUiOverlayStyle>(
          value: AppStatusBarAndOrientationsTheme.systemUiOverlayStyle,
          child: BlocSelector<JobSeekerMainBloc, JobSeekerMainState, int>(
            selector: (state) => state.currentIndex,
            builder: (context, currentIndex) => Scaffold(
              extendBody: true,
              backgroundColor: context.colors.surface,
              body: SafeArea(
                bottom: false,
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: horizontalPadding,
                    vertical: 12,
                  ),
                  child: IndexedStack(
                    index: currentIndex,
                    children: [
                      TickerMode(
                        enabled: currentIndex == 0,
                        child: const JobSeekerCompaniesTab(),
                      ),
                      TickerMode(
                        enabled: currentIndex == 1,
                        child: const JobSeekerProfileTab(),
                      ),
                      TickerMode(
                        enabled: currentIndex == 2,
                        child: const JobSeekerSettingsTab(),
                      ),
                    ],
                  ),
                ),
              ),
              bottomNavigationBar: SafeArea(
                top: false,
                child: FloatingBottomNavBar(
                  currentIndex: currentIndex,
                  onTap: (index) {
                    context.read<JobSeekerMainBloc>().add(
                      JobSeekerMainEvent.tabSelected(index),
                    );
                    if (index == 2) {
                      context.read<JobSeekerProfileBloc>().add(
                        const JobSeekerProfileEvent.refreshRequested(),
                      );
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
          ),
        ),
      ),
    );
  }
}
