import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:m_kemet/src/core/di/service_locator.dart';
import 'package:m_kemet/src/core/extensions/context_extension.dart';
import 'package:m_kemet/src/core/extensions/sized_box_helper.dart';
import 'package:m_kemet/src/core/theme/app_sizes.dart';
import 'package:m_kemet/src/core/widgets/buttons/custom_back_button.dart';
import 'package:m_kemet/src/core/widgets/feedback/custom_snack_bar.dart';
import 'package:m_kemet/src/core/widgets/layout/app_scaffold.dart';
import 'package:m_kemet/src/core/widgets/skeleton/skeleton_dummies.dart';
import 'package:m_kemet/src/features/bookmarks/presentation/bloc/bookmarks_bloc.dart';
import 'package:m_kemet/src/features/bookmarks/presentation/bloc/bookmarks_event.dart';
import 'package:m_kemet/src/features/bookmarks/presentation/bloc/bookmarks_state.dart';
import 'package:m_kemet/src/features/company/domain/entities/candidate_entity.dart';
import 'package:m_kemet/src/features/company/presentation/bloc/candidate_detail_bloc.dart';
import 'package:m_kemet/src/features/company/presentation/bloc/candidate_detail_state.dart';
import 'package:m_kemet/src/features/company/presentation/widgets/candidate_detail/candidate_detail_action_bar.dart';
import 'package:m_kemet/src/features/company/presentation/widgets/candidate_detail/candidate_detail_summary_card.dart';
import 'package:m_kemet/src/features/company/presentation/widgets/candidate_detail/candidate_qualifications_card.dart';
import 'package:m_kemet/src/features/company/presentation/widgets/candidate_detail/candidate_video_card.dart';
import 'package:material_ui/material_ui.dart';
import 'package:skeletonizer/skeletonizer.dart';

class CandidateDetailScreen extends StatelessWidget {
  final CandidateEntity candidate;

  const CandidateDetailScreen({super.key, required this.candidate});

  @override
  Widget build(BuildContext context) => MultiBlocProvider(
    providers: [
      BlocProvider<CandidateDetailBloc>(
        create: (context) =>
            sl<CandidateDetailBloc>(param1: candidate)..fetchCandidateDetail(),
      ),
      // Expose the global singleton BookmarksBloc to this route's context
      BlocProvider<BookmarksBloc>.value(value: sl<BookmarksBloc>()),
    ],
    child: MultiBlocListener(
      listeners: [
        BlocListener<BookmarksBloc, BookmarksState>(
          // Keep the local detail state in sync with BookmarksBloc
          // (handles rollbacks when the API call fails)
          listener: (context, bookmarksState) {
            final cubit = context.read<CandidateDetailBloc>();
            final serverId = cubit.state.candidate.id;
            final isSaved = bookmarksState.bookmarkedIds.contains(serverId);
            cubit.syncBookmarkState(isSaved: isSaved);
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
      ],
      child: BlocConsumer<CandidateDetailBloc, CandidateDetailState>(
        listener: (context, state) {
          if (state.contactRequestMessage != null) {
            CustomSnackBar.showSuccess(
              context,
              message: state.contactRequestMessage!,
            );
          } else if (state.errorMessage != null &&
              !state.isSendingContactRequest) {
            CustomSnackBar.showError(context, message: state.errorMessage!);
          }
        },
        builder: (context, state) {
          final currentCandidate = state.candidate;
          final isLoading = state.status == CandidateDetailStatus.loading;
          final displayCandidate = isLoading
              ? SkeletonDummies.candidate
              : currentCandidate;

          return AppScaffold(
            safeTop: true,
            backgroundColor: context.colors.surface,
            body: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.symmetric(
                horizontal: AppPadding.pW12,
                vertical: AppPadding.pH12,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const CustomBackButton(),
                      8.szW,
                      Expanded(
                        child: Text(
                          S.of(context).candidateProfileTitle,
                          style: context.textTheme.titleLarge,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      IconButton(
                        onPressed: () {
                          // BookmarksBloc handles the optimistic update, API
                          // call and rollback; the BlocListener above syncs
                          // CandidateDetailBloc state automatically.
                          context.read<BookmarksBloc>().add(
                            BookmarksToggleRequested(currentCandidate),
                          );
                        },
                        icon: Icon(
                          currentCandidate.isSaved
                              ? Icons.bookmark_rounded
                              : Icons.bookmark_border_rounded,
                          color: currentCandidate.isSaved
                              ? context.statusColors.warning
                              : context.colors.primary,
                          size: 24,
                        ),
                      ),
                    ],
                  ),

                  20.szH,

                  Skeletonizer(
                    enabled: isLoading,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CandidateDetailSummaryCard(candidate: displayCandidate),

                        16.szH,

                        CandidateVideoCard(
                          videoUrl: displayCandidate.introVideoUrl,
                          thumbnailUrl: displayCandidate.videoThumbnailUrl,
                        ),

                        CandidateQualificationsCard(
                          candidate: displayCandidate,
                        ),

                        24.szH,

                        const CandidateDetailActionBar(),
                      ],
                    ),
                  ),

                  20.szH,
                ],
              ),
            ),
          );
        },
      ),
    ),
  );
}
