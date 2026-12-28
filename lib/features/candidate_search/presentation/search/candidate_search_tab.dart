import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:m_kemet/core/extensions/context_extension.dart';
import 'package:m_kemet/core/theme/app_sizes.dart';
import 'package:m_kemet/core/widgets/buttons/scroll_to_top_button.dart';
import 'package:m_kemet/features/candidate_search/presentation/search/bloc/candidate_search_bloc.dart';
import 'package:m_kemet/features/candidate_search/presentation/search/bloc/candidate_search_event.dart';
import 'package:m_kemet/features/candidate_search/presentation/search/bloc/candidate_search_state.dart';
import 'package:m_kemet/features/candidate_search/presentation/search/widgets/candidate_results_sliver_list.dart';
import 'package:m_kemet/features/candidate_search/presentation/search/widgets/candidate_search_header.dart';
import 'package:m_kemet/shared/domain/entities/candidate_entity.dart';
import 'package:material_ui/material_ui.dart';

class CandidateSearchTab extends StatefulWidget {
  final ValueChanged<CandidateEntity> onViewCandidateProfile;

  const CandidateSearchTab({
    required this.onViewCandidateProfile,
    super.key,
  });

  @override
  State<CandidateSearchTab> createState() => _CandidateSearchTabState();
}

class _CandidateSearchTabState extends State<CandidateSearchTab> {
  late final TextEditingController _searchController;
  late final ScrollController _scrollController;
  final ValueNotifier<bool> _showBackToTop = ValueNotifier<bool>(false);

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController();
    _scrollController = ScrollController()..addListener(_onScroll);
  }

  @override
  void dispose() {
    _searchController.dispose();
    _scrollController
      ..removeListener(_onScroll)
      ..dispose();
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
      unawaited(
        _scrollController.animateTo(
          0,
          duration: const Duration(milliseconds: 500),
          curve: Curves.easeOutCubic,
        ),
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
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.paddingOf(context).bottom;

    return Stack(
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
                  child: CandidateSearchHeader(
                    searchController: _searchController,
                  ),
                ),
              ),
              CandidateResultsSliverList(
                onViewCandidateProfile: widget.onViewCandidateProfile,
              ),
            ],
          ),
        ),
        PositionedDirectional(
          bottom: bottomInset > 0 ? bottomInset : 12,
          end: 16,
          child: ScrollToTopButton(
            visibleListenable: _showBackToTop,
            onPressed: _scrollToTop,
          ),
        ),
      ],
    );
  }
}
