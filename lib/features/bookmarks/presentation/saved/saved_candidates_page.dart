import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:m_kemet/core/di/service_locator.dart';
import 'package:m_kemet/core/extensions/context_extension.dart';
import 'package:m_kemet/core/theme/app_sizes.dart';
import 'package:m_kemet/core/theme/responsive.dart';
import 'package:m_kemet/core/widgets/buttons/custom_back_button.dart';
import 'package:m_kemet/core/widgets/feedback/custom_snack_bar.dart';
import 'package:m_kemet/core/widgets/layout/internet_restore_listener.dart';
import 'package:m_kemet/features/bookmarks/domain/entities/shared/bookmarks_failure.dart';
import 'package:m_kemet/features/bookmarks/presentation/saved/bloc/bookmarks_bloc.dart';
import 'package:m_kemet/features/bookmarks/presentation/saved/bloc/bookmarks_event.dart';
import 'package:m_kemet/features/bookmarks/presentation/saved/bloc/bookmarks_state.dart';
import 'package:m_kemet/features/bookmarks/presentation/saved/widgets/saved_candidates_sliver_list.dart';
import 'package:m_kemet/features/bookmarks/presentation/shared/bookmarks_l10n_mapper.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:material_ui/material_ui.dart';

class SavedCandidatesPage extends StatelessWidget {
  const SavedCandidatesPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Shared lazy singleton owned by DI — never close on dispose.
    final bookmarksBloc = sl<BookmarksBloc>()
      ..add(const BookmarksEvent.fetchRequested());
    return BlocProvider<BookmarksBloc>.value(
      value: bookmarksBloc,
      child: const _SavedCandidatesView(),
    );
  }
}

class _SavedCandidatesView extends StatefulWidget {
  const _SavedCandidatesView();

  @override
  State<_SavedCandidatesView> createState() => _SavedCandidatesViewState();
}

class _SavedCandidatesViewState extends State<_SavedCandidatesView>
    with InternetRestoreListener {
  @override
  void initState() {
    super.initState();
    listenForInternetRestore(
      () => context.read<BookmarksBloc>().add(
        const BookmarksEvent.fetchRequested(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final horizontalPadding = Responsive.contentHorizontalPadding(
      MediaQuery.sizeOf(context).width,
    );

    return BlocListener<BookmarksBloc, BookmarksState>(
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
      child: Scaffold(
        backgroundColor: context.colors.surface,
        body: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
            child: const CustomScrollView(
              physics: BouncingScrollPhysics(),
              slivers: [
                _SavedCandidatesHeader(),
                SavedCandidatesSliverList(),
                SliverToBoxAdapter(child: SizedBox(height: 20)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _SavedCandidatesHeader extends StatelessWidget {
  const _SavedCandidatesHeader();

  @override
  Widget build(BuildContext context) => SliverPadding(
    padding: const EdgeInsets.only(top: AppPadding.pH12, bottom: 20),
    sliver: SliverToBoxAdapter(
      child: Row(
        spacing: 12,
        children: [
          const CustomBackButton(),
          Expanded(
            child: Text(
              S.of(context).savedCandidatesTitle,
              overflow: TextOverflow.ellipsis,
              style: context.textTheme.titleLarge,
            ),
          ),
        ],
      ),
    ),
  );
}
