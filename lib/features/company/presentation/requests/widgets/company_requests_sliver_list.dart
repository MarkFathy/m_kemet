import 'dart:async';

import 'package:flutter/foundation.dart' show listEquals;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:m_kemet/core/navigation/named_routes.dart';
import 'package:m_kemet/core/navigation/navigator.dart';
import 'package:m_kemet/core/widgets/feedback/empty_state.dart';
import 'package:m_kemet/core/widgets/feedback/network_error_widget.dart';
import 'package:m_kemet/core/widgets/layout/responsive_card_sliver_list.dart';
import 'package:m_kemet/features/company/domain/entities/requests/company_contact_request_entity.dart';
import 'package:m_kemet/features/company/presentation/requests/bloc/company_requests_bloc.dart';
import 'package:m_kemet/features/company/presentation/requests/bloc/company_requests_event.dart';
import 'package:m_kemet/features/company/presentation/requests/bloc/company_requests_state.dart';
import 'package:m_kemet/features/company/presentation/requests/widgets/company_contact_request_card.dart';
import 'package:m_kemet/features/company/presentation/requests/widgets/company_request_skeleton_dummies.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:material_ui/material_ui.dart';

class CompanyRequestsSliverList extends StatelessWidget {
  const CompanyRequestsSliverList({super.key});

  @override
  Widget build(BuildContext context) =>
      BlocBuilder<CompanyRequestsBloc, CompanyRequestsState>(
        buildWhen: (prev, curr) =>
            prev.status != curr.status ||
            !listEquals(prev.requests, curr.requests),
        builder: (context, state) {
          final isLoading =
              state.status == CompanyRequestsStatus.loading &&
              state.requests.isEmpty;

          if (!isLoading &&
              state.status == CompanyRequestsStatus.failure &&
              state.requests.isEmpty) {
            return SliverFillRemaining(
              hasScrollBody: false,
              child: Padding(
                padding: const EdgeInsets.only(top: 40),
                child: NetworkErrorWidget(
                  onRetry: () => context.read<CompanyRequestsBloc>().add(
                    const CompanyRequestsEvent.fetchRequested(),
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
              ? CompanyRequestSkeletonDummies.contactRequestList()
              : state.requests;

          return ResponsiveCardSliverList<CompanyContactRequestEntity>(
            items: requests,
            isLoading: isLoading,
            itemBuilder: (_, request, _) => CompanyContactRequestCard(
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
        },
      );
}
