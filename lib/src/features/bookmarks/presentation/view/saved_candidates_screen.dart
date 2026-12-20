import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:m_kemet/src/core/di/service_locator.dart';
import 'package:m_kemet/src/core/extensions/context_extension.dart';
import 'package:m_kemet/src/core/extensions/sized_box_helper.dart';
import 'package:m_kemet/src/core/navigation/named_routes.dart';
import 'package:m_kemet/src/core/navigation/navigator.dart';
import 'package:m_kemet/src/core/responsive/responsive.dart';
import 'package:m_kemet/src/core/theme/app_sizes.dart';
import 'package:m_kemet/src/core/widgets/buttons/custom_back_button.dart';
import 'package:m_kemet/src/core/widgets/connectivity/internet_restore_listener.dart';
import 'package:m_kemet/src/core/widgets/feedback/custom_snack_bar.dart';
import 'package:m_kemet/src/core/widgets/feedback/empty_state.dart';
import 'package:m_kemet/src/core/widgets/feedback/network_error_widget.dart';
import 'package:m_kemet/src/core/widgets/layout/app_scaffold.dart';
import 'package:m_kemet/src/core/widgets/skeleton/skeleton_dummies.dart';
import 'package:m_kemet/src/features/bookmarks/presentation/bloc/bookmarks_bloc.dart';
import 'package:m_kemet/src/features/bookmarks/presentation/bloc/bookmarks_event.dart';
import 'package:m_kemet/src/features/bookmarks/presentation/bloc/bookmarks_state.dart';
import 'package:m_kemet/src/features/candidate_search/presentation/widgets/candidate_card.dart';
import 'package:material_ui/material_ui.dart';
import 'package:skeletonizer/skeletonizer.dart';

class SavedCandidatesScreen extends StatefulWidget {
  const SavedCandidatesScreen({super.key});

  @override
  State<SavedCandidatesScreen> createState() => _SavedCandidatesScreenState();
}

class _SavedCandidatesScreenState extends State<SavedCandidatesScreen>
    with InternetRestoreListener {
  late final BookmarksBloc _bookmarksBloc;

  @override
  void initState() {
    super.initState();
    // Use the global singleton so state is shared with CandidateDetailScreen
    // & CompanyMainScreen, and fetch once per screen open.
    _bookmarksBloc = sl<BookmarksBloc>()..add(const BookmarksFetchRequested());
    listenForInternetRestore(
      () => _bookmarksBloc.add(const BookmarksFetchRequested()),
    );
  }

  @override
  Widget build(BuildContext context) => BlocProvider<BookmarksBloc>.value(
    value: _bookmarksBloc,
    child: BlocListener<BookmarksBloc, BookmarksState>(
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
      child: AppScaffold(
        safeTop: true,
        backgroundColor: context.colors.surface,
        body: CustomScrollView(
          physics: const BouncingScrollPhysics(),
          slivers: [
            SliverPadding(
              padding: const EdgeInsets.only(top: AppPadding.pH12),
              sliver: SliverToBoxAdapter(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const CustomBackButton(),
                        12.szW,
                        Expanded(
                          child: Text(
                            S.of(context).savedCandidatesTitle,
                            overflow: TextOverflow.ellipsis,
                            style: context.textTheme.titleLarge,
                          ),
                        ),
                      ],
                    ),

                    20.szH,
                  ],
                ),
              ),
            ),

            BlocBuilder<BookmarksBloc, BookmarksState>(
              buildWhen: (prev, curr) =>
                  prev.status != curr.status ||
                  !identical(
                    prev.bookmarkedCandidates,
                    curr.bookmarkedCandidates,
                  ),
              builder: (context, state) {
                final isLoading = state.status == BookmarksStatus.loading;
                final savedList = isLoading
                    ? SkeletonDummies.candidateList()
                    : state.bookmarkedCandidates;

                if (!isLoading &&
                    state.status == BookmarksStatus.failure &&
                    savedList.isEmpty) {
                  return SliverFillRemaining(
                    hasScrollBody: false,
                    child: NetworkErrorWidget(
                      onRetry: () => context.read<BookmarksBloc>().add(
                        const BookmarksFetchRequested(),
                      ),
                    ),
                  );
                }

                if (!isLoading && savedList.isEmpty) {
                  return SliverFillRemaining(
                    hasScrollBody: false,
                    child: Padding(
                      padding: const EdgeInsets.only(top: 20),
                      child: EmptyState(
                        icon: Icons.bookmark_border_rounded,
                        title: S.of(context).noSavedCandidates,
                        subtitle: S.of(context).savedCandidatesEmptySub,
                      ),
                    ),
                  );
                }

                final isTablet = Responsive.isTabletOrWider(
                  MediaQuery.sizeOf(context).width,
                );
                final rowCount = isTablet
                    ? (savedList.length + 1) ~/ 2
                    : savedList.length;

                Widget buildCard(int idx) {
                  final candidate = savedList[idx];
                  return CandidateCard(
                    candidate: candidate.copyWith(isSaved: true),
                    onViewProfile: () {
                      unawaited(
                        Go.toNamed(
                          NamedRoutes.candidateDetail,
                          arguments: candidate,
                        ),
                      );
                    },
                    onToggleSave: () {
                      context.read<BookmarksBloc>().add(
                        BookmarksToggleRequested(candidate),
                      );
                    },
                  );
                }

                return Skeletonizer.sliver(
                  enabled: isLoading,
                  child: SliverList(
                    delegate: SliverChildBuilderDelegate((context, index) {
                      final bottomGap = index == rowCount - 1 ? 0.0 : 14.0;
                      if (!isTablet) {
                        return Padding(
                          padding: EdgeInsets.only(bottom: bottomGap),
                          child: buildCard(index),
                        );
                      }

                      final firstIndex = index * 2;
                      final secondIndex = firstIndex + 1;
                      return Padding(
                        padding: EdgeInsets.only(bottom: bottomGap),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(child: buildCard(firstIndex)),
                            const SizedBox(width: 14),
                            Expanded(
                              child: secondIndex < savedList.length
                                  ? buildCard(secondIndex)
                                  : const SizedBox.shrink(),
                            ),
                          ],
                        ),
                      );
                    }, childCount: rowCount),
                  ),
                );
              },
            ),

            const SliverToBoxAdapter(child: SizedBox(height: 20)),
          ],
        ),
      ),
    ),
  );
}
