import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:m_kemet/core/di/service_locator.dart';
import 'package:m_kemet/core/extensions/context_extension.dart';
import 'package:m_kemet/core/extensions/sized_box_helper.dart';
import 'package:m_kemet/core/theme/app_sizes.dart';
import 'package:m_kemet/core/theme/responsive.dart';
import 'package:m_kemet/core/widgets/buttons/custom_back_button.dart';
import 'package:m_kemet/core/widgets/feedback/custom_snack_bar.dart';
import 'package:m_kemet/features/bookmarks/domain/entities/shared/bookmarks_failure.dart';
import 'package:m_kemet/features/bookmarks/presentation/saved/bloc/bookmarks_bloc.dart';
import 'package:m_kemet/features/bookmarks/presentation/saved/bloc/bookmarks_event.dart';
import 'package:m_kemet/features/bookmarks/presentation/saved/bloc/bookmarks_state.dart';
import 'package:m_kemet/features/bookmarks/presentation/shared/bookmarks_l10n_mapper.dart';
import 'package:m_kemet/features/company/domain/entities/shared/company_failure.dart';
import 'package:m_kemet/features/company/presentation/candidate_detail/bloc/candidate_detail_bloc.dart';
import 'package:m_kemet/features/company/presentation/candidate_detail/bloc/candidate_detail_event.dart';
import 'package:m_kemet/features/company/presentation/candidate_detail/bloc/candidate_detail_state.dart';
import 'package:m_kemet/features/company/presentation/candidate_detail/widgets/candidate_detail_action_bar.dart';
import 'package:m_kemet/features/company/presentation/candidate_detail/widgets/candidate_detail_summary_card.dart';
import 'package:m_kemet/features/company/presentation/candidate_detail/widgets/candidate_qualifications_card.dart';
import 'package:m_kemet/features/company/presentation/candidate_detail/widgets/candidate_video_card.dart';
import 'package:m_kemet/features/company/presentation/shared/company_l10n_mapper.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:m_kemet/shared/domain/entities/candidate_entity.dart';
import 'package:m_kemet/shared/presentation/skeleton_dummies.dart';
import 'package:material_ui/material_ui.dart';
import 'package:skeletonizer/skeletonizer.dart';

class CandidateDetailPage extends StatelessWidget {
  final CandidateEntity candidate;

  const CandidateDetailPage({super.key, required this.candidate});

  @override
  Widget build(BuildContext context) => MultiBlocProvider(
    providers: [
      BlocProvider<CandidateDetailBloc>(
        create: (_) =>
            sl<CandidateDetailBloc>(param1: candidate)
              ..add(const CandidateDetailEvent.fetchRequested()),
      ),
      // Expose the global singleton BookmarksBloc to this route's context
      BlocProvider<BookmarksBloc>.value(value: sl<BookmarksBloc>()),
    ],
    child: const _CandidateDetailView(),
  );
}

class _CandidateDetailView extends StatelessWidget {
  const _CandidateDetailView();

  @override
  Widget build(BuildContext context) {
    final horizontalPadding = Responsive.contentHorizontalPadding(
      MediaQuery.sizeOf(context).width,
    );

    return MultiBlocListener(
      listeners: [
        BlocListener<BookmarksBloc, BookmarksState>(
          listener: (context, bookmarksState) {
            final bloc = context.read<CandidateDetailBloc>();
            final serverId = bloc.state.candidate.id;
            final isSaved = bookmarksState.bookmarkedIds.contains(serverId);
            bloc.add(CandidateDetailEvent.bookmarkSynced(isSaved));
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
        BlocListener<CandidateDetailBloc, CandidateDetailState>(
          listenWhen: (prev, curr) =>
              prev.contactRequestMessage != curr.contactRequestMessage ||
              prev.failure != curr.failure,
          listener: (context, state) {
            if (state.contactRequestMessage != null) {
              CustomSnackBar.showSuccess(
                context,
                message: state.contactRequestMessage!,
              );
            } else if (state.failure != null &&
                state.failure is! CancelledCompanyFailure &&
                !state.isSendingContactRequest) {
              CustomSnackBar.showError(
                context,
                message: state.failure!.toLocalizedMessage(context),
              );
            }
          },
        ),
      ],
      child: Scaffold(
        backgroundColor: context.colors.surface,
        body: SafeArea(
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            padding: EdgeInsets.symmetric(
              horizontal: horizontalPadding,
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
                    BlocSelector<
                      CandidateDetailBloc,
                      CandidateDetailState,
                      CandidateEntity
                    >(
                      selector: (state) => state.candidate,
                      builder: (context, currentCandidate) => IconButton(
                        onPressed: () {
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
                    ),
                  ],
                ),
                20.szH,
                BlocBuilder<CandidateDetailBloc, CandidateDetailState>(
                  buildWhen: (prev, curr) =>
                      prev.status != curr.status ||
                      prev.candidate != curr.candidate,
                  builder: (context, state) {
                    final isLoading =
                        state.status == CandidateDetailStatus.loading;
                    final displayCandidate = isLoading
                        ? SkeletonDummies.candidate
                        : state.candidate;

                    return Skeletonizer(
                      enabled: isLoading,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CandidateDetailSummaryCard(
                            candidate: displayCandidate,
                          ),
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
                    );
                  },
                ),
                20.szH,
              ],
            ),
          ),
        ),
      ),
    );
  }
}
