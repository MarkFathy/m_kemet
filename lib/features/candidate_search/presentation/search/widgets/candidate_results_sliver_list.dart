import 'package:flutter/foundation.dart' show listEquals;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:m_kemet/core/error/exceptions.dart';
import 'package:m_kemet/core/widgets/feedback/empty_state.dart';
import 'package:m_kemet/core/widgets/feedback/network_error_widget.dart';
import 'package:m_kemet/core/widgets/layout/responsive_card_sliver_list.dart';
import 'package:m_kemet/features/bookmarks/presentation/saved/bloc/bookmarks_bloc.dart';
import 'package:m_kemet/features/bookmarks/presentation/saved/bloc/bookmarks_event.dart';
import 'package:m_kemet/features/candidate_search/presentation/search/bloc/candidate_search_bloc.dart';
import 'package:m_kemet/features/candidate_search/presentation/search/bloc/candidate_search_event.dart';
import 'package:m_kemet/features/candidate_search/presentation/search/bloc/candidate_search_state.dart';
import 'package:m_kemet/features/candidate_search/presentation/search/widgets/candidate_card.dart';
import 'package:m_kemet/features/candidate_search/presentation/shared/candidate_search_l10n_mapper.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:m_kemet/shared/domain/entities/candidate_entity.dart';
import 'package:m_kemet/shared/presentation/skeleton_dummies.dart';
import 'package:material_ui/material_ui.dart';

class CandidateResultsSliverList extends StatelessWidget {
  final ValueChanged<CandidateEntity> onViewCandidateProfile;

  const CandidateResultsSliverList({
    required this.onViewCandidateProfile,
    super.key,
  });

  @override
  Widget build(BuildContext context) =>
      BlocBuilder<CandidateSearchBloc, CandidateSearchState>(
        buildWhen: (prev, curr) =>
            prev.status != curr.status ||
            prev.failure != curr.failure ||
            prev.isLoadingMore != curr.isLoadingMore ||
            !listEquals(prev.candidates, curr.candidates),
        builder: (context, state) {
          final isLoading =
              (state.status == CandidateSearchStatus.initial ||
                  state.status == CandidateSearchStatus.loading) &&
              state.candidates.isEmpty;

          if (!isLoading &&
              state.status == CandidateSearchStatus.failure &&
              state.candidates.isEmpty) {
            final failure = state.failure;
            final isNetworkError = failure == null || failure.isNetworkFailure;
            final bottomInset = MediaQuery.paddingOf(context).bottom;

            return SliverPadding(
              padding: EdgeInsets.only(bottom: bottomInset),
              sliver: SliverFillRemaining(
                hasScrollBody: false,
                child: NetworkErrorWidget(
                  exception: isNetworkError
                      ? const NetworkException(NetworkErrorKind.noInternet)
                      : null,
                  onRetry: () => context.read<CandidateSearchBloc>().add(
                    const CandidateSearchEvent.fetchRequested(),
                  ),
                ),
              ),
            );
          }

          if (!isLoading && state.candidates.isEmpty) {
            final bottomInset = MediaQuery.paddingOf(context).bottom;

            return SliverPadding(
              padding: EdgeInsets.only(bottom: bottomInset),
              sliver: SliverFillRemaining(
                hasScrollBody: false,
                child: EmptyState(
                  icon: Icons.search_off_rounded,
                  title: S.of(context).noSearchResultsTitle,
                  subtitle: S.of(context).noSearchResultsSub,
                  padding: const EdgeInsets.symmetric(
                    vertical: 24,
                    horizontal: 12,
                  ),
                ),
              ),
            );
          }

          final candidates = isLoading
              ? SkeletonDummies.candidateList()
              : state.candidates;

          return ResponsiveCardSliverList<CandidateEntity>(
            items: candidates,
            isLoading: isLoading,
            isLoadingMore: !isLoading && state.isLoadingMore,
            bottomPadding: 100,
            itemKeyBuilder: (candidate, index) => ValueKey<String>(
              isLoading ? 'skeleton-$index' : candidate.id,
            ),
            itemBuilder: (_, candidate, _) => _CandidateItemCard(
              candidate: candidate,
              onViewCandidateProfile: onViewCandidateProfile,
            ),
          );
        },
      );
}

class _CandidateItemCard extends StatelessWidget {
  final CandidateEntity candidate;
  final ValueChanged<CandidateEntity> onViewCandidateProfile;

  const _CandidateItemCard({
    required this.candidate,
    required this.onViewCandidateProfile,
  });

  @override
  Widget build(BuildContext context) => CandidateCard(
    candidate: candidate,
    onViewProfile: () => onViewCandidateProfile(candidate),
    onToggleSave: () {
      context.read<BookmarksBloc>().add(BookmarksToggleRequested(candidate));
      context.read<CandidateSearchBloc>().add(
        CandidateSearchEvent.bookmarkToggled(candidate.id),
      );
    },
  );
}
