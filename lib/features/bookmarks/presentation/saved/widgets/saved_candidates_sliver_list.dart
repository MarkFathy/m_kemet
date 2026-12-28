import 'dart:async';

import 'package:flutter/foundation.dart' show listEquals;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:m_kemet/core/navigation/named_routes.dart';
import 'package:m_kemet/core/navigation/navigator.dart';
import 'package:m_kemet/core/widgets/feedback/empty_state.dart';
import 'package:m_kemet/core/widgets/feedback/network_error_widget.dart';
import 'package:m_kemet/core/widgets/layout/responsive_card_sliver_list.dart';
import 'package:m_kemet/features/bookmarks/presentation/saved/bloc/bookmarks_bloc.dart';
import 'package:m_kemet/features/bookmarks/presentation/saved/bloc/bookmarks_event.dart';
import 'package:m_kemet/features/bookmarks/presentation/saved/bloc/bookmarks_state.dart';
import 'package:m_kemet/features/candidate_search/presentation/search/widgets/candidate_card.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:m_kemet/shared/domain/entities/candidate_entity.dart';
import 'package:m_kemet/shared/presentation/skeleton_dummies.dart';
import 'package:material_ui/material_ui.dart';

class SavedCandidatesSliverList extends StatelessWidget {
  const SavedCandidatesSliverList({super.key});

  @override
  Widget build(BuildContext context) =>
      BlocBuilder<BookmarksBloc, BookmarksState>(
        buildWhen: (prev, curr) =>
            prev.status != curr.status ||
            !listEquals(prev.bookmarkedCandidates, curr.bookmarkedCandidates),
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
                  const BookmarksEvent.fetchRequested(),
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

          return ResponsiveCardSliverList<CandidateEntity>(
            items: savedList,
            isLoading: isLoading,
            itemBuilder: (context, candidate, _) => CandidateCard(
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
                  BookmarksEvent.toggleRequested(candidate),
                );
              },
            ),
          );
        },
      );
}
