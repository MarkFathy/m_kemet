import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:m_kemet/src/config/res/color_manager.dart';
import 'package:m_kemet/src/core/app_cubit/app_bloc.dart';
import 'package:m_kemet/src/core/app_cubit/app_state.dart';
import 'package:m_kemet/src/core/navigation/named_routes.dart';
import 'package:m_kemet/src/core/navigation/navigator.dart';
import 'package:m_kemet/src/core/services/internet_connection_service.dart';
import 'package:m_kemet/src/core/services/service_locator/service_locator.dart';
import 'package:m_kemet/src/core/widgets/app_scaffold.dart';
import 'package:m_kemet/src/core/widgets/custom_snack_bar.dart';
import 'package:m_kemet/src/core/widgets/floating_bottom_nav_bar.dart';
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
  final TextEditingController _searchController = TextEditingController();
  StreamSubscription<void>? _networkRestoreSubscription;

  @override
  void initState() {
    super.initState();
    sl<BookmarksBloc>().add(const BookmarksFetchRequested());
    sl<CompanyRequestsBloc>().add(const CompanyRequestsFetchRequested());
    _networkRestoreSubscription = sl<IInternetConnectionService>()
        .connectivityRestoredStream
        .listen((_) => _reloadData());
  }

  void _reloadData() {
    if (!mounted) return;
    // The State's context is above this screen's local providers, so resolve
    // the shared singletons directly instead of using context.read.
    sl<CandidateSearchBloc>().add(const CandidateSearchEvent.fetchRequested());
    sl<BookmarksBloc>().add(const BookmarksFetchRequested());
    unawaited(sl<AuthBloc>().getProfile());
    sl<CompanyRequestsBloc>().add(
      const CompanyRequestsFetchRequested(isRefresh: true),
    );
  }

  @override
  void dispose() {
    unawaited(_networkRestoreSubscription?.cancel());
    _searchController.dispose();
    super.dispose();
  }

  void _onViewCandidateProfile(CandidateEntity candidate) {
    unawaited(Go.toNamed(NamedRoutes.candidateDetail, arguments: candidate));
  }

  @override
  Widget build(BuildContext context) => MultiBlocProvider(
    providers: [
      BlocProvider<CandidateSearchBloc>(
        create: (context) =>
            sl<CandidateSearchBloc>()
              ..add(const CandidateSearchEvent.fetchRequested()),
      ),
      // Expose the global BookmarksBloc singleton — same instance reused in all routes
      BlocProvider<BookmarksBloc>.value(value: sl<BookmarksBloc>()),
      BlocProvider<AuthBloc>(
        create: (context) {
          final bloc = sl<AuthBloc>();
          unawaited(bloc.getProfile());
          return bloc;
        },
      ),
      BlocProvider<CompanyRequestsBloc>.value(value: sl<CompanyRequestsBloc>()),
    ],
    child: MultiBlocListener(
      listeners: [
        BlocListener<BookmarksBloc, BookmarksState>(
          // Sync CandidateSearchBloc whenever BookmarksBloc changes (rollbacks, confirmations)
          listener: (context, bookmarksState) {
            final searchBloc = context.read<CandidateSearchBloc>();
            for (final candidate in searchBloc.state.candidates) {
              final serverSaved = bookmarksState.bookmarkedIds.contains(
                candidate.id,
              );
              if (candidate.isSaved != serverSaved) {
                searchBloc.add(
                  CandidateSearchEvent.bookmarkSynced(
                    candidateId: candidate.id,
                    isSaved: serverSaved,
                  ),
                );
              }
            }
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
              const CandidateSearchEvent.fetchRequested(),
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
        backgroundColor: AppColors.pageBg,
        body: IndexedStack(
          index: _currentIndex,
          children: [
            CandidateSearchTab(
              searchController: _searchController,
              onViewCandidateProfile: _onViewCandidateProfile,
            ),
            const RequestsTab(),
            const ProfileTab(),
            const SettingsTab(),
          ],
        ),
        bottomNavigationBar: FloatingBottomNavBar(
          currentIndex: _currentIndex,
          onTap: (index) => setState(() => _currentIndex = index),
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
