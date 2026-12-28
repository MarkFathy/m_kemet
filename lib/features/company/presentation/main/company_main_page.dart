import 'dart:async';

import 'package:flutter/foundation.dart' show setEquals;
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:m_kemet/core/bloc/app_bloc.dart';
import 'package:m_kemet/core/bloc/app_state.dart';
import 'package:m_kemet/core/di/service_locator.dart';
import 'package:m_kemet/core/extensions/context_extension.dart';
import 'package:m_kemet/core/navigation/named_routes.dart';
import 'package:m_kemet/core/navigation/navigator.dart';
import 'package:m_kemet/core/theme/responsive.dart';
import 'package:m_kemet/core/theme/status_bar_and_orientations_theme.dart';
import 'package:m_kemet/core/widgets/feedback/custom_snack_bar.dart';
import 'package:m_kemet/core/widgets/layout/floating_bottom_nav_bar.dart';
import 'package:m_kemet/core/widgets/layout/internet_restore_listener.dart';
import 'package:m_kemet/features/auth/presentation/shared/bloc/auth_bloc.dart';
import 'package:m_kemet/features/bookmarks/domain/entities/shared/bookmarks_failure.dart';
import 'package:m_kemet/features/bookmarks/presentation/saved/bloc/bookmarks_bloc.dart';
import 'package:m_kemet/features/bookmarks/presentation/saved/bloc/bookmarks_event.dart';
import 'package:m_kemet/features/bookmarks/presentation/saved/bloc/bookmarks_state.dart';
import 'package:m_kemet/features/bookmarks/presentation/shared/bookmarks_l10n_mapper.dart';
import 'package:m_kemet/features/candidate_search/presentation/search/bloc/candidate_search_bloc.dart';
import 'package:m_kemet/features/candidate_search/presentation/search/bloc/candidate_search_event.dart';
import 'package:m_kemet/features/candidate_search/presentation/search/candidate_search_tab.dart';
import 'package:m_kemet/features/company/presentation/main/bloc/company_main_bloc.dart';
import 'package:m_kemet/features/company/presentation/main/bloc/company_main_event.dart';
import 'package:m_kemet/features/company/presentation/main/bloc/company_main_state.dart';
import 'package:m_kemet/features/company/presentation/profile/company_profile_tab.dart';
import 'package:m_kemet/features/company/presentation/requests/bloc/company_requests_bloc.dart';
import 'package:m_kemet/features/company/presentation/requests/bloc/company_requests_event.dart';
import 'package:m_kemet/features/company/presentation/requests/company_requests_tab.dart';
import 'package:m_kemet/features/company/presentation/settings/company_settings_tab.dart';
import 'package:m_kemet/features/notifications/presentation/notifications/bloc/notifications_bloc.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:m_kemet/shared/domain/entities/candidate_entity.dart';
import 'package:material_ui/material_ui.dart';

class CompanyMainPage extends StatelessWidget {
  final int initialIndex;

  const CompanyMainPage({super.key, this.initialIndex = 0});

  @override
  Widget build(BuildContext context) {
    final bookmarksBloc = sl<BookmarksBloc>()
      ..add(const BookmarksFetchRequested());
    final requestsBloc = sl<CompanyRequestsBloc>()
      ..add(const CompanyRequestsEvent.fetchRequested());
    final notificationsBloc = sl<NotificationsBloc>()
      ..loadNotificationStatus();

    return MultiBlocProvider(
      providers: [
        BlocProvider<CompanyMainBloc>(
          create: (_) => sl<CompanyMainBloc>(param1: initialIndex),
        ),
        BlocProvider<CandidateSearchBloc>(
          create: (_) =>
              sl<CandidateSearchBloc>()
                ..add(const CandidateSearchEvent.fetchRequested()),
        ),
        BlocProvider<AuthBloc>(
          lazy: false,
          create: (_) {
            final authBloc = sl<AuthBloc>();
            unawaited(authBloc.getProfile());
            return authBloc;
          },
        ),
        // Shared lazy singletons owned by DI — never close on dispose.
        BlocProvider<BookmarksBloc>.value(value: bookmarksBloc),
        BlocProvider<CompanyRequestsBloc>.value(value: requestsBloc),
        BlocProvider<NotificationsBloc>.value(value: notificationsBloc),
      ],
      child: const _CompanyMainView(),
    );
  }
}

class _CompanyMainView extends StatefulWidget {
  const _CompanyMainView();

  @override
  State<_CompanyMainView> createState() => _CompanyMainViewState();
}

class _CompanyMainViewState extends State<_CompanyMainView>
    with InternetRestoreListener {
  @override
  void initState() {
    super.initState();
    // CompanyRequestsBloc subscribes to connectivity internally;
    // keep CandidateSearch, Bookmarks, and Auth refresh parity here.
    listenForInternetRestore(() {
      if (!mounted) return;
      context.read<CandidateSearchBloc>().add(
        const CandidateSearchEvent.fetchRequested(),
      );
      context.read<BookmarksBloc>().add(const BookmarksFetchRequested());
      unawaited(context.read<AuthBloc>().getProfile());
    });
  }

  void _onViewCandidateProfile(CandidateEntity candidate) {
    unawaited(Go.toNamed(NamedRoutes.candidateDetail, arguments: candidate));
  }

  @override
  Widget build(BuildContext context) {
    final horizontalPadding = Responsive.scaffoldHorizontalPadding(
      MediaQuery.sizeOf(context).width,
    );

    return MultiBlocListener(
      listeners: [
        BlocListener<BookmarksBloc, BookmarksState>(
          listenWhen: (previous, current) =>
              !setEquals(previous.bookmarkedIds, current.bookmarkedIds),
          listener: (context, bookmarksState) {
            context.read<CandidateSearchBloc>().add(
              CandidateSearchEvent.bookmarksSynced(
                bookmarksState.bookmarkedIds,
              ),
            );
          },
        ),
        BlocListener<BookmarksBloc, BookmarksState>(
          listenWhen: (previous, current) =>
              previous.feedback != current.feedback ||
              previous.failure != current.failure,
          listener: (context, bookmarksState) {
            if (bookmarksState.failure != null &&
                bookmarksState.failure is! CancelledBookmarksFailure) {
              CustomSnackBar.showError(
                context,
                message: bookmarksState.failure!.toLocalizedMessage(context),
              );
            } else if (bookmarksState.feedback != null) {
              CustomSnackBar.showSuccess(
                context,
                message: bookmarksState.feedback!.toLocalizedMessage(context),
              );
            }
          },
        ),
        BlocListener<AppBloc, AppState>(
          listenWhen: (previous, current) =>
              previous.locale != current.locale,
          listener: (context, state) {
            context.read<CandidateSearchBloc>().add(
              const CandidateSearchEvent.fetchRequested(refreshLookups: true),
            );
            context.read<BookmarksBloc>().add(
              const BookmarksFetchRequested(),
            );
            unawaited(context.read<AuthBloc>().getProfile());
            context.read<CompanyRequestsBloc>().add(
              const CompanyRequestsEvent.fetchRequested(isRefresh: true),
            );
          },
        ),
      ],
      child: AnnotatedRegion<SystemUiOverlayStyle>(
        value: AppStatusBarAndOrientationsTheme.systemUiOverlayStyle,
        child: BlocBuilder<CompanyMainBloc, CompanyMainState>(
          buildWhen: (prev, curr) =>
              prev.currentIndex != curr.currentIndex ||
              !setEquals(prev.visitedTabs, curr.visitedTabs),
          builder: (context, mainState) {
            final currentIndex = mainState.currentIndex;
            final visitedTabs = mainState.visitedTabs;
            return Scaffold(
              extendBody: true,
              backgroundColor: context.colors.surface,
              body: SafeArea(
                bottom: false,
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
                  child: IndexedStack(
                    index: currentIndex,
                    children: [
                      TickerMode(
                        enabled: currentIndex == 0,
                        child: CandidateSearchTab(
                          onViewCandidateProfile: _onViewCandidateProfile,
                        ),
                      ),
                      TickerMode(
                        enabled: currentIndex == 1,
                        child: visitedTabs.contains(1)
                            ? const RequestsTab()
                            : const SizedBox.shrink(),
                      ),
                      TickerMode(
                        enabled: currentIndex == 2,
                        child: visitedTabs.contains(2)
                            ? const ProfileTab()
                            : const SizedBox.shrink(),
                      ),
                      TickerMode(
                        enabled: currentIndex == 3,
                        child: visitedTabs.contains(3)
                            ? const SettingsTab()
                            : const SizedBox.shrink(),
                      ),
                    ],
                  ),
                ),
              ),
              bottomNavigationBar: SafeArea(
                top: false,
                child: FloatingBottomNavBar(
                  currentIndex: currentIndex,
                  onTap: (index) => context.read<CompanyMainBloc>().add(
                    CompanyMainEvent.tabSelected(index),
                  ),
                  items: [
                    FloatingNavItem(
                      icon: Icons.person_search_outlined,
                      activeIcon: Icons.person_search_rounded,
                      label: S.of(context).navSearchCandidates,
                    ),
                    FloatingNavItem(
                      icon: Icons.assignment_outlined,
                      activeIcon: Icons.assignment_rounded,
                      label: S.of(context).navRequests,
                    ),
                    FloatingNavItem(
                      icon: Icons.business_outlined,
                      activeIcon: Icons.business_rounded,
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
            );
          },
        ),
      ),
    );
  }
}
