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
import 'package:m_kemet/src/core/widgets/empty_state.dart';
import 'package:m_kemet/src/core/widgets/network_error_widget.dart';
import 'package:m_kemet/src/core/widgets/shimmer/shimmer.dart';
import 'package:m_kemet/src/features/company/presentation/bloc/company_requests_bloc.dart';
import 'package:m_kemet/src/features/company/presentation/bloc/company_requests_event.dart';
import 'package:m_kemet/src/features/company/presentation/bloc/company_requests_state.dart';
import 'package:m_kemet/src/features/company/presentation/widgets/requests/company_contact_request_card.dart';
import 'package:material_ui/material_ui.dart';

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
          color: AppColors.darkNavy,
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
                              style: getTextStyle().darkNavy.w700.s20,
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
                                color: AppColors.softBlueBg,
                                borderRadius: BorderRadius.circular(999),
                              ),
                              child: Text(
                                S
                                    .of(context)
                                    .requestsCountBadge(state.requests.length),
                                style: getTextStyle().darkNavy.w600.s12,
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
    if (state.status == CompanyRequestsStatus.loading &&
        state.requests.isEmpty) {
      return const SliverToBoxAdapter(
        child: Padding(
          padding: EdgeInsets.only(top: 40),
          child: CandidateListShimmer(),
        ),
      );
    }

    if (state.status == CompanyRequestsStatus.failure &&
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

    if (state.requests.isEmpty) {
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

    return SliverList(
      delegate: SliverChildBuilderDelegate((context, index) {
        final request = state.requests[index];
        return Padding(
          padding: EdgeInsets.only(
            bottom: index == state.requests.length - 1 ? 0 : 14,
          ),
          child: CompanyContactRequestCard(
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
          ),
        );
      }, childCount: state.requests.length),
    );
  }
}
