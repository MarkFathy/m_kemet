import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:m_kemet/src/core/extensions/context_extension.dart';
import 'package:m_kemet/src/core/extensions/sized_box_helper.dart';
import 'package:m_kemet/src/core/responsive/responsive.dart';
import 'package:m_kemet/src/core/theme/app_sizes.dart';
import 'package:m_kemet/src/core/theme/color_manager.dart';
import 'package:m_kemet/src/core/widgets/feedback/empty_state.dart';
import 'package:m_kemet/src/core/widgets/skeleton/skeleton_dummies.dart';
import 'package:m_kemet/src/features/bookmarks/presentation/bloc/bookmarks_bloc.dart';
import 'package:m_kemet/src/features/bookmarks/presentation/bloc/bookmarks_event.dart';
import 'package:m_kemet/src/features/candidate_search/presentation/bloc/candidate_search_bloc.dart';
import 'package:m_kemet/src/features/candidate_search/presentation/bloc/candidate_search_event.dart';
import 'package:m_kemet/src/features/candidate_search/presentation/bloc/candidate_search_state.dart';
import 'package:m_kemet/src/features/candidate_search/presentation/widgets/candidate_active_filters_bar.dart';
import 'package:m_kemet/src/features/candidate_search/presentation/widgets/candidate_card.dart';
import 'package:m_kemet/src/features/candidate_search/presentation/widgets/candidate_search_bar.dart';
import 'package:m_kemet/src/features/company/domain/entities/candidate_entity.dart';
import 'package:m_kemet/src/features/notifications/presentation/widgets/notification_bell_button.dart';
import 'package:material_ui/material_ui.dart';
import 'package:skeletonizer/skeletonizer.dart';

class CandidateSearchTab extends StatefulWidget {
  final TextEditingController searchController;
  final void Function(CandidateEntity candidate) onViewCandidateProfile;

  const CandidateSearchTab({
    super.key,
    required this.searchController,
    required this.onViewCandidateProfile,
  });

  @override
  State<CandidateSearchTab> createState() => _CandidateSearchTabState();
}

class _CandidateSearchTabState extends State<CandidateSearchTab> {
  late final ScrollController _scrollController;
  final ValueNotifier<bool> _showBackToTop = ValueNotifier<bool>(false);

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController()..addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    _showBackToTop.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (!_scrollController.hasClients) return;
    if (!_scrollController.position.hasContentDimensions) return;

    if (_isBottom) {
      final bloc = context.read<CandidateSearchBloc>();
      final state = bloc.state;
      if (state.status == CandidateSearchStatus.success &&
          !state.isLoadingMore &&
          state.hasMore) {
        bloc.add(const CandidateSearchEvent.loadMoreRequested());
      }
    }

    final shouldShow = _scrollController.offset > 300;
    if (shouldShow != _showBackToTop.value) {
      _showBackToTop.value = shouldShow;
    }
  }

  void _scrollToTop() {
    if (_scrollController.hasClients) {
      _scrollController.animateTo(
        0,
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeOutCubic,
      );
    }
  }

  bool get _isBottom {
    if (!_scrollController.hasClients) return false;
    final maxScroll = _scrollController.position.maxScrollExtent;
    final currentScroll = _scrollController.offset;
    return currentScroll >= (maxScroll - 250);
  }

  @override
  Widget build(BuildContext context) => Stack(
    children: [
      RefreshIndicator(
        onRefresh: () =>
            context.read<CandidateSearchBloc>().fetch(isRefresh: true),
        color: context.colors.primary,
        child: CustomScrollView(
          controller: _scrollController,
          scrollCacheExtent: const ScrollCacheExtent.pixels(800),
          physics: const AlwaysScrollableScrollPhysics(
            parent: BouncingScrollPhysics(),
          ),
          slivers: [
            SliverPadding(
              padding: const EdgeInsets.only(top: AppPadding.pH12),
              sliver: SliverToBoxAdapter(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            S.of(context).employerSearchTitle,
                            overflow: TextOverflow.ellipsis,
                            style: context.textTheme.titleLarge,
                          ),
                        ),
                        const NotificationBellButton(),
                      ],
                    ),

                    14.szH,

                    // Search Bar & Filter Button Row
                    CandidateSearchBar(controller: widget.searchController),

                    // Active Filters indicator chip bar
                    const CandidateActiveFiltersBar(),

                    20.szH,
                  ],
                ),
              ),
            ),

            // Dynamic Search Results
            _buildSearchResults(),

            const SliverToBoxAdapter(child: SizedBox(height: 100)),
          ],
        ),
      ),

      // Scroll to Top Floating Action Button
      _buildScrollToTopButton(),
    ],
  );

  Widget _buildSearchResults() =>
      BlocBuilder<CandidateSearchBloc, CandidateSearchState>(
        buildWhen: (prev, curr) =>
            prev.status != curr.status ||
            prev.errorMessage != curr.errorMessage ||
            prev.isLoadingMore != curr.isLoadingMore ||
            !identical(prev.candidates, curr.candidates),
        builder: (context, state) {
          final isLoading = state.status == CandidateSearchStatus.loading;

          if (!isLoading && state.status == CandidateSearchStatus.failure) {
            final isNetworkError =
                state.errorMessage == null ||
                state.errorMessage!.contains('host lookup') ||
                state.errorMessage!.contains('connection') ||
                state.errorMessage!.contains('SocketException') ||
                state.errorMessage!.contains('اتصال') ||
                state.errorMessage!.contains('انترنت') ||
                state.errorMessage!.contains('Internet');

            return SliverFillRemaining(
              hasScrollBody: false,
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () => context.read<CandidateSearchBloc>().add(
                  const CandidateSearchEvent.fetchRequested(),
                ),
                child: EmptyState(
                  icon: isNetworkError
                      ? Icons.wifi_off_rounded
                      : Icons.error_outline_rounded,
                  title: isNetworkError
                      ? S.of(context).noInternetTitle
                      : (state.errorMessage ?? S.of(context).noInternetTitle),
                ),
              ),
            );
          }

          if (!isLoading && state.candidates.isEmpty) {
            return SliverFillRemaining(
              hasScrollBody: false,
              child: EmptyState(
                icon: Icons.search_off_rounded,
                title: S.of(context).noSearchResultsTitle,
                subtitle: S.of(context).noSearchResultsSub,
              ),
            );
          }

          final candidates = isLoading
              ? SkeletonDummies.candidateList()
              : state.candidates;
          final isTablet = Responsive.isTabletOrWider(
            MediaQuery.sizeOf(context).width,
          );
          final rowCount = isTablet
              ? (candidates.length + 1) ~/ 2
              : candidates.length;
          final showFooter = !isLoading && state.isLoadingMore;

          final sliverList = SliverList(
            delegate: SliverChildBuilderDelegate((context, index) {
              if (index >= rowCount) {
                return const Padding(
                  padding: EdgeInsets.symmetric(vertical: 20),
                  child: Center(
                    child: SizedBox(
                      width: 24,
                      height: 24,
                      child: CircularProgressIndicator(
                        strokeWidth: 2.5,
                        valueColor: AlwaysStoppedAnimation<Color>(
                          AppColors.darkNavy,
                        ),
                      ),
                    ),
                  ),
                );
              }

              final bottomGap = index == rowCount - 1 ? 0.0 : 14.0;

              if (!isTablet) {
                return Padding(
                  key: isLoading
                      ? ValueKey<String>('skeleton-$index')
                      : ValueKey<String>(candidates[index].id),
                  padding: EdgeInsets.only(bottom: bottomGap),
                  child: _buildCard(candidates[index]),
                );
              }

              final firstIndex = index * 2;
              final secondIndex = firstIndex + 1;
              return Padding(
                key: isLoading
                    ? ValueKey<String>('skeleton-row-$index')
                    : ValueKey<String>(
                        '${candidates[firstIndex].id}-${secondIndex < candidates.length ? candidates[secondIndex].id : 'end'}',
                      ),
                padding: EdgeInsets.only(bottom: bottomGap),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(child: _buildCard(candidates[firstIndex])),
                    const SizedBox(width: 14),
                    Expanded(
                      child: secondIndex < candidates.length
                          ? _buildCard(candidates[secondIndex])
                          : const SizedBox.shrink(),
                    ),
                  ],
                ),
              );
            }, childCount: rowCount + (showFooter ? 1 : 0)),
          );

          return isLoading
              ? Skeletonizer.sliver(child: sliverList)
              : sliverList;
        },
      );

  Widget _buildCard(CandidateEntity candidate) => CandidateCard(
    candidate: candidate,
    onViewProfile: () => widget.onViewCandidateProfile(candidate),
    onToggleSave: () {
      context.read<BookmarksBloc>().add(BookmarksToggleRequested(candidate));
      context.read<CandidateSearchBloc>().add(
        CandidateSearchEvent.bookmarkToggled(candidate.id),
      );
    },
  );

  static const Widget _scrollToTopVisual = DecoratedBox(
    decoration: BoxDecoration(
      color: AppColors.darkNavy,
      shape: BoxShape.circle,
    ),
    child: SizedBox(
      width: 46,
      height: 46,
      child: Icon(
        Icons.keyboard_arrow_up_rounded,
        color: AppColors.whiteColor,
        size: 28,
      ),
    ),
  );

  Widget _buildScrollToTopButton() => ValueListenableBuilder<bool>(
    valueListenable: _showBackToTop,
    child: _scrollToTopVisual,
    builder: (context, show, child) {
      final bottomInset = MediaQuery.paddingOf(context).bottom;
      return PositionedDirectional(
        bottom: bottomInset > 0 ? bottomInset : 12,
        end: 16,
        child: RepaintBoundary(
          child: IgnorePointer(
            ignoring: !show,
            child: AnimatedScale(
              scale: show ? 1.0 : 0.0,
              duration: const Duration(milliseconds: 250),
              curve: Curves.easeOutBack,
              child: AnimatedOpacity(
                opacity: show ? 1.0 : 0.0,
                duration: const Duration(milliseconds: 200),
                child: Material(
                  color: AppColors.transparentColor,
                  child: InkWell(
                    onTap: show ? _scrollToTop : null,
                    customBorder: const CircleBorder(),
                    child: child,
                  ),
                ),
              ),
            ),
          ),
        ),
      );
    },
  );
}
