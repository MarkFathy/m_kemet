import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:m_kemet/core/di/service_locator.dart';
import 'package:m_kemet/core/extensions/context_extension.dart';
import 'package:m_kemet/core/theme/app_sizes.dart';
import 'package:m_kemet/core/theme/responsive.dart';
import 'package:m_kemet/core/theme/status_bar_and_orientations_theme.dart';
import 'package:m_kemet/core/widgets/buttons/custom_back_button.dart';
import 'package:m_kemet/core/widgets/feedback/app_progress_indicator.dart';
import 'package:m_kemet/core/widgets/feedback/empty_state.dart';
import 'package:m_kemet/core/widgets/feedback/network_error_widget.dart';
import 'package:m_kemet/features/job_seeker/presentation/contact_requests/bloc/my_contact_requests_bloc.dart';
import 'package:m_kemet/features/job_seeker/presentation/contact_requests/bloc/my_contact_requests_event.dart';
import 'package:m_kemet/features/job_seeker/presentation/contact_requests/bloc/my_contact_requests_state.dart';
import 'package:m_kemet/features/job_seeker/presentation/contact_requests/contact_request_card.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:material_ui/material_ui.dart';

class MyContactRequestsPage extends StatelessWidget {
  const MyContactRequestsPage({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider<MyContactRequestsBloc>(
    create: (_) =>
        sl<MyContactRequestsBloc>()
          ..add(const MyContactRequestsEvent.fetchRequested()),
    child: const _MyContactRequestsView(),
  );
}

class _MyContactRequestsView extends StatelessWidget {
  const _MyContactRequestsView();

  @override
  Widget build(BuildContext context) {
    final horizontalPadding = Responsive.contentHorizontalPadding(
      MediaQuery.sizeOf(context).width,
    );

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: AppStatusBarAndOrientationsTheme.systemUiOverlayStyle,
      child: Scaffold(
        backgroundColor: context.colors.surface,
        body: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: horizontalPadding,
              vertical: 12,
            ),
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppPadding.pW12,
                    vertical: AppPadding.pH12,
                  ),
                  child: Row(
                    spacing: 12,
                    children: [
                      const CustomBackButton(),
                      Expanded(
                        child: Text(
                          S.of(context).companyContactRequestsTitle,
                          style: context.textTheme.titleLarge,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ),
                const Expanded(child: _MyContactRequestsBody()),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _MyContactRequestsBody extends StatelessWidget {
  const _MyContactRequestsBody();

  @override
  Widget build(BuildContext context) =>
      BlocBuilder<MyContactRequestsBloc, MyContactRequestsState>(
        buildWhen: (prev, curr) =>
            prev.status != curr.status ||
            prev.failure != curr.failure ||
            !identical(prev.requests, curr.requests),
        builder: (context, state) {
          final isLoading =
              (state.status == MyContactRequestsStatus.initial ||
                  state.status == MyContactRequestsStatus.loading) &&
              state.requests.isEmpty;

          if (isLoading) {
            return const Center(child: AppProgressIndicator());
          }

          if (state.status == MyContactRequestsStatus.failure &&
              state.requests.isEmpty) {
            return NetworkErrorWidget(
              onRetry: () => context.read<MyContactRequestsBloc>().add(
                const MyContactRequestsEvent.fetchRequested(),
              ),
            );
          }

          return RefreshIndicator(
            onRefresh: () =>
                context.read<MyContactRequestsBloc>().fetch(isRefresh: true),
            color: context.colors.primary,
            child: CustomScrollView(
              physics: const AlwaysScrollableScrollPhysics(
                parent: BouncingScrollPhysics(),
              ),
              slivers: [
                if (state.requests.isEmpty)
                  SliverFillRemaining(
                    hasScrollBody: false,
                    child: EmptyState(
                      icon: Icons.mark_email_read_outlined,
                      title: S.of(context).noContactRequestsCurrently,
                      subtitle: S.of(context).noContactRequestsSub,
                    ),
                  )
                else
                  SliverPadding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppPadding.pW12,
                      vertical: AppPadding.pH12,
                    ),
                    sliver: SliverList.separated(
                      itemCount: state.requests.length,
                      separatorBuilder: (_, _) => const SizedBox(height: 12),
                      itemBuilder: (context, index) =>
                          ContactRequestCard(item: state.requests[index]),
                    ),
                  ),
              ],
            ),
          );
        },
      );
}
