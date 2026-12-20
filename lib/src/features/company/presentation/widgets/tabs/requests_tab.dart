import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:m_kemet/src/core/extensions/context_extension.dart';
import 'package:m_kemet/src/core/extensions/sized_box_helper.dart';
import 'package:m_kemet/src/core/navigation/named_routes.dart';
import 'package:m_kemet/src/core/navigation/navigator.dart';
import 'package:m_kemet/src/core/responsive/responsive.dart';
import 'package:m_kemet/src/core/theme/app_sizes.dart';
import 'package:m_kemet/src/core/widgets/feedback/empty_state.dart';
import 'package:m_kemet/src/core/widgets/feedback/network_error_widget.dart';
import 'package:m_kemet/src/core/widgets/skeleton/skeleton_dummies.dart';
import 'package:m_kemet/src/features/company/presentation/bloc/company_requests_bloc.dart';
import 'package:m_kemet/src/features/company/presentation/bloc/company_requests_event.dart';
import 'package:m_kemet/src/features/company/presentation/bloc/company_requests_state.dart';
import 'package:m_kemet/src/features/company/presentation/widgets/requests/company_contact_request_card.dart';
import 'package:material_ui/material_ui.dart';
import 'package:skeletonizer/skeletonizer.dart';

class RequestsTab extends StatelessWidget {
  const RequestsTab({super.key});

  @override
  Widget build(BuildContext context) =>
      BlocBuilder<CompanyRequestsBloc, CompanyRequestsState>(
        buildWhen: (prev, curr) =>
            prev.status != curr.status ||
            !identical(prev.requests, curr.requests),
        builder: (context, state) => RefreshIndicator(
          onRefresh: () =>
              context.read<CompanyRequestsBloc>().fetch(isRefresh: true),
          color: context.colors.primary,
          child: CustomScrollView(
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
                      // Header with Title & Request Count Badge
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Text(
                              S.of(context).requestsTitle,
                              overflow: TextOverflow.ellipsis,
                              style: context.textTheme.titleLarge,
                            ),
                          ),
                          if (state.requests.isNotEmpty) ...[
                            8.szW,
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: context.colors.secondaryContainer,
                                borderRadius: BorderRadius.circular(999),
                              ),
                              child: Text(
                                S
                                    .of(context)
                                    .requestsCountBadge(state.requests.length),
                                style: context.textTheme.labelMedium,
                              ),
                            ),
                          ],
                        ],
                      ),

                      16.szH,
                    ],
                  ),
                ),
              ),

              // Content
              _buildBody(context, state),

              const SliverToBoxAdapter(child: SizedBox(height: 100)),
            ],
          ),
        ),
      );

  Widget _buildBody(BuildContext context, CompanyRequestsState state) {
    final isLoading =
        state.status == CompanyRequestsStatus.loading && state.requests.isEmpty;

    if (!isLoading &&
        state.status == CompanyRequestsStatus.failure &&
        state.requests.isEmpty) {
      return SliverFillRemaining(
        hasScrollBody: false,
        child: Padding(
          padding: const EdgeInsets.only(top: 40),
          child: NetworkErrorWidget(
            onRetry: () => context.read<CompanyRequestsBloc>().add(
              const CompanyRequestsFetchRequested(),
            ),
          ),
        ),
      );
    }

    if (!isLoading && state.requests.isEmpty) {
      return SliverFillRemaining(
        hasScrollBody: false,
        child: Padding(
          padding: const EdgeInsets.only(top: 40),
          child: EmptyState(
            icon: Icons.assignment_outlined,
            title: S.of(context).noRequestsTitle,
            subtitle: S.of(context).noRequestsSub,
          ),
        ),
      );
    }

    final requests = isLoading
        ? SkeletonDummies.contactRequestList()
        : state.requests;
    final isTablet = Responsive.isTabletOrWider(
      MediaQuery.sizeOf(context).width,
    );
    final rowCount = isTablet ? (requests.length + 1) ~/ 2 : requests.length;

    Widget buildCard(int idx) {
      final request = requests[idx];
      return CompanyContactRequestCard(
        request: request,
        onViewProfile: request.candidate != null
            ? () {
                unawaited(
                  Go.toNamed(
                    NamedRoutes.candidateDetail,
                    arguments: request.candidate,
                  ),
                );
              }
            : null,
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
                  child: secondIndex < requests.length
                      ? buildCard(secondIndex)
                      : const SizedBox.shrink(),
                ),
              ],
            ),
          );
        }, childCount: rowCount),
      ),
    );
  }
}
