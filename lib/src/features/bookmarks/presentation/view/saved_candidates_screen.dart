import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:m_kemet/src/config/res/app_sizes.dart';
import 'package:m_kemet/src/config/res/color_manager.dart';
import 'package:m_kemet/src/config/res/font_manager.dart';
import 'package:m_kemet/src/config/res/text_style_extensions.dart';
import 'package:m_kemet/src/core/extensions/sized_box_helper.dart';
import 'package:m_kemet/src/core/navigation/named_routes.dart';
import 'package:m_kemet/src/core/navigation/navigator.dart';
import 'package:m_kemet/src/core/services/service_locator/service_locator.dart';
import 'package:m_kemet/src/core/widgets/app_scaffold.dart';
import 'package:m_kemet/src/core/widgets/buttons/custom_back_button.dart';
import 'package:m_kemet/src/core/widgets/custom_snack_bar.dart';
import 'package:m_kemet/src/core/widgets/empty_state.dart';
import 'package:m_kemet/src/core/widgets/internet_restore_listener.dart';
import 'package:m_kemet/src/core/widgets/network_error_widget.dart';
import 'package:m_kemet/src/core/widgets/shimmer/shimmer.dart';
import 'package:m_kemet/src/features/bookmarks/presentation/bloc/bookmarks_bloc.dart';
import 'package:m_kemet/src/features/bookmarks/presentation/bloc/bookmarks_event.dart';
import 'package:m_kemet/src/features/bookmarks/presentation/bloc/bookmarks_state.dart';
import 'package:m_kemet/src/features/candidate_search/presentation/widgets/candidate_card.dart';
import 'package:material_ui/material_ui.dart';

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
        backgroundColor: AppColors.pageBg,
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
                            style: getTextStyle().darkNavy.w700.s20,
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
                final savedList = state.bookmarkedCandidates;

                if (state.status == BookmarksStatus.loading) {
                  return const SliverToBoxAdapter(
                    child: CandidateListShimmer(),
                  );
                }

                if (state.status == BookmarksStatus.failure &&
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

                if (savedList.isEmpty) {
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

                return SliverList(
                  delegate: SliverChildBuilderDelegate((context, index) {
                    final candidate = savedList[index];
                    return Padding(
                      padding: EdgeInsets.only(
                        bottom: index == savedList.length - 1 ? 0 : 14,
                      ),
                      child: CandidateCard(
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
                      ),
                    );
                  }, childCount: savedList.length),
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
