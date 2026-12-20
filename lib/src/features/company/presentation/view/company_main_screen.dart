import 'dart:async';

import 'package:flutter/foundation.dart' show setEquals;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:m_kemet/src/core/bloc/app_bloc.dart';
import 'package:m_kemet/src/core/bloc/app_state.dart';
import 'package:m_kemet/src/core/di/service_locator.dart';
import 'package:m_kemet/src/core/extensions/context_extension.dart';
import 'package:m_kemet/src/core/navigation/named_routes.dart';
import 'package:m_kemet/src/core/navigation/navigator.dart';
import 'package:m_kemet/src/core/services/internet_connection_service.dart';
import 'package:m_kemet/src/core/widgets/feedback/custom_snack_bar.dart';
import 'package:m_kemet/src/core/widgets/layout/app_scaffold.dart';
import 'package:m_kemet/src/core/widgets/layout/floating_bottom_nav_bar.dart';
import 'package:m_kemet/src/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:m_kemet/src/features/bookmarks/presentation/bloc/bookmarks_bloc.dart';
import 'package:m_kemet/src/features/bookmarks/presentation/bloc/bookmarks_event.dart';
import 'package:m_kemet/src/features/bookmarks/presentation/bloc/bookmarks_state.dart';
import 'package:m_kemet/src/features/candidate_search/presentation/bloc/candidate_search_bloc.dart';
import 'package:m_kemet/src/features/candidate_search/presentation/bloc/candidate_search_event.dart';
import 'package:m_kemet/src/features/candidate_search/presentation/widgets/candidate_search_tab.dart';
import 'package:m_kemet/src/features/company/domain/entities/candidate_entity.dart';
import 'package:m_kemet/src/features/company/presentation/bloc/company_requests_bloc.dart';
import 'package:m_kemet/src/features/company/presentation/bloc/company_requests_event.dart';
import 'package:m_kemet/src/features/company/presentation/widgets/tabs/profile_tab.dart';
import 'package:m_kemet/src/features/company/presentation/widgets/tabs/requests_tab.dart';
import 'package:m_kemet/src/features/company/presentation/widgets/tabs/settings_tab.dart';
import 'package:material_ui/material_ui.dart';

class CompanyMainScreen extends StatefulWidget {
  const CompanyMainScreen({super.key});

  @override
  State<CompanyMainScreen> createState() => _CompanyMainScreenState();
}

class _CompanyMainScreenState extends State<CompanyMainScreen> {
  int _currentIndex = 0;
  final Set<int> _visitedTabs = <int>{0};
  final TextEditingController _searchController = TextEditingController();
  late final CandidateSearchBloc _searchBloc;
  late final AuthBloc _authBloc;
  StreamSubscription<void>? _networkRestoreSubscription;

  @override
  void initState() {
    super.initState();
    _searchBloc = sl<CandidateSearchBloc>()
      ..add(const CandidateSearchEvent.fetchRequested());
    _authBloc = sl<AuthBloc>();
    unawaited(_authBloc.getProfile());
    sl<BookmarksBloc>().add(const BookmarksFetchRequested());
    sl<CompanyRequestsBloc>().add(const CompanyRequestsFetchRequested());
    _networkRestoreSubscription = sl<IInternetConnectionService>()
        .connectivityRestoredStream
        .listen((_) => _reloadData());
  }

  void _reloadData() {
    if (!mounted) return;
    _searchBloc.add(const CandidateSearchEvent.fetchRequested());
    sl<BookmarksBloc>().add(const BookmarksFetchRequested());
    unawaited(_authBloc.getProfile());
    sl<CompanyRequestsBloc>().add(
      const CompanyRequestsFetchRequested(isRefresh: true),
    );
  }

  @override
  void dispose() {
    unawaited(_networkRestoreSubscription?.cancel());
    _searchController.dispose();
    unawaited(_searchBloc.close());
    unawaited(_authBloc.close());
    super.dispose();
  }

  void _onViewCandidateProfile(CandidateEntity candidate) {
    unawaited(Go.toNamed(NamedRoutes.candidateDetail, arguments: candidate));
  }

  @override
  Widget build(BuildContext context) => MultiBlocProvider(
    providers: [
      BlocProvider<CandidateSearchBloc>.value(value: _searchBloc),
      // Expose the global BookmarksBloc singleton — same instance reused in all routes
      BlocProvider<BookmarksBloc>.value(value: sl<BookmarksBloc>()),
      BlocProvider<AuthBloc>.value(value: _authBloc),
      BlocProvider<CompanyRequestsBloc>.value(value: sl<CompanyRequestsBloc>()),
    ],
    child: MultiBlocListener(
      listeners: [
        BlocListener<BookmarksBloc, BookmarksState>(
          listenWhen: (previous, current) =>
              !setEquals(previous.bookmarkedIds, current.bookmarkedIds),
          // Sync CandidateSearchBloc in a single batch whenever BookmarksBloc changes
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
              previous.successMessage != current.successMessage ||
              previous.errorMessage != current.errorMessage,
          listener: (context, bookmarksState) {
            if (bookmarksState.errorMessage != null) {
              CustomSnackBar.showError(
                context,
                message: bookmarksState.errorMessage!,
              );
            } else if (bookmarksState.successMessage != null) {
              CustomSnackBar.showSuccess(
                context,
                message: bookmarksState.successMessage!,
              );
            }
          },
        ),
        BlocListener<AppBloc, AppState>(
          listenWhen: (previous, current) => previous.locale != current.locale,
          listener: (context, state) {
            // Immediately refresh candidates and saved lists when language changes
            context.read<CandidateSearchBloc>().add(
              const CandidateSearchEvent.fetchRequested(refreshLookups: true),
            );
            context.read<BookmarksBloc>().add(const BookmarksFetchRequested());
            unawaited(context.read<AuthBloc>().getProfile());
            context.read<CompanyRequestsBloc>().add(
              const CompanyRequestsFetchRequested(isRefresh: true),
            );
          },
        ),
      ],
      child: AppScaffold(
        safeTop: true,
        extendBody: true,
        backgroundColor: context.colors.surface,
        body: IndexedStack(
          index: _currentIndex,
          children: [
            TickerMode(
              enabled: _currentIndex == 0,
              child: CandidateSearchTab(
                searchController: _searchController,
                onViewCandidateProfile: _onViewCandidateProfile,
              ),
            ),
            TickerMode(
              enabled: _currentIndex == 1,
              child: _visitedTabs.contains(1)
                  ? const RequestsTab()
                  : const SizedBox.shrink(),
            ),
            TickerMode(
              enabled: _currentIndex == 2,
              child: _visitedTabs.contains(2)
                  ? const ProfileTab()
                  : const SizedBox.shrink(),
            ),
            TickerMode(
              enabled: _currentIndex == 3,
              child: _visitedTabs.contains(3)
                  ? const SettingsTab()
                  : const SizedBox.shrink(),
            ),
          ],
        ),
        bottomNavigationBar: FloatingBottomNavBar(
          currentIndex: _currentIndex,
          onTap: (index) => setState(() {
            _currentIndex = index;
            _visitedTabs.add(index);
          }),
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
    ),
  );
}
