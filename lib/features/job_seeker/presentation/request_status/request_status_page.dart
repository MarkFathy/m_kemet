import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:m_kemet/core/di/service_locator.dart';
import 'package:m_kemet/core/extensions/context_extension.dart';
import 'package:m_kemet/core/extensions/sized_box_helper.dart';
import 'package:m_kemet/core/navigation/named_routes.dart';
import 'package:m_kemet/core/navigation/navigator.dart';
import 'package:m_kemet/core/services/session_manager.dart';
import 'package:m_kemet/core/theme/app_sizes.dart';
import 'package:m_kemet/core/theme/responsive.dart';
import 'package:m_kemet/core/theme/status_bar_and_orientations_theme.dart';
import 'package:m_kemet/core/widgets/buttons/custom_back_button.dart';
import 'package:m_kemet/core/widgets/buttons/custom_button.dart';
import 'package:m_kemet/core/widgets/feedback/network_error_widget.dart';
import 'package:m_kemet/features/job_seeker/domain/entities/contact_requests/request_approval_status.dart';
import 'package:m_kemet/features/job_seeker/presentation/request_status/bloc/request_status_bloc.dart';
import 'package:m_kemet/features/job_seeker/presentation/request_status/bloc/request_status_event.dart';
import 'package:m_kemet/features/job_seeker/presentation/request_status/bloc/request_status_state.dart';
import 'package:m_kemet/features/job_seeker/presentation/request_status/widgets/approved_status_card.dart';
import 'package:m_kemet/features/job_seeker/presentation/request_status/widgets/pending_status_card.dart';
import 'package:m_kemet/features/job_seeker/presentation/request_status/widgets/rejected_status_card.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:material_ui/material_ui.dart';

class RequestStatusPage extends StatelessWidget {
  final RequestApprovalStatus initialStatus;

  const RequestStatusPage({
    super.key,
    this.initialStatus = RequestApprovalStatus.pending,
  });

  @override
  Widget build(BuildContext context) => BlocProvider<RequestStatusBloc>(
    create: (_) =>
        sl<RequestStatusBloc>(param1: initialStatus)
          ..add(const RequestStatusEvent.fetchRequested()),
    child: const _RequestStatusView(),
  );
}

class _RequestStatusView extends StatelessWidget {
  const _RequestStatusView();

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
            child: RefreshIndicator(
              onRefresh: () => context.read<RequestStatusBloc>().fetch(),
              color: context.colors.primary,
              backgroundColor: context.colors.onPrimary,
              child: SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(
                  parent: BouncingScrollPhysics(),
                ),
                padding: const EdgeInsets.symmetric(vertical: AppPadding.pH12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      spacing: 8,
                      children: [
                        CustomBackButton(
                          onPressed: () {
                            if (Go.canPop) {
                              Go.back();
                            } else {
                              unawaited(
                                Go.offAllNamed(NamedRoutes.jobSeekerMain),
                              );
                            }
                          },
                        ),
                        Expanded(
                          child: Text(
                            S.of(context).requestStatusScreenTitle,
                            style: context.textTheme.titleLarge,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                    20.szH,
                    const _RequestStatusBody(),
                    16.szH,
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _RequestStatusBody extends StatelessWidget {
  const _RequestStatusBody();

  Future<void> _onResubmit() async {
    await SessionManager.setJobSeekerProfileCompleted(false);
    await Go.offAllNamed(NamedRoutes.jobSeekerProfileSetup);
  }

  @override
  Widget build(BuildContext context) =>
      BlocBuilder<RequestStatusBloc, RequestStatusState>(
        buildWhen: (prev, curr) =>
            prev.status != curr.status ||
            prev.approvalStatus != curr.approvalStatus ||
            prev.requestId != curr.requestId ||
            !identical(prev.documents, curr.documents),
        builder: (context, state) {
          final isLoading =
              state.status == RequestStatusLoadStatus.initial ||
              state.status == RequestStatusLoadStatus.loading;

          if (isLoading) {
            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 80),
              child: Center(
                child: CircularProgressIndicator(color: context.colors.primary),
              ),
            );
          }

          if (state.status == RequestStatusLoadStatus.failure) {
            return NetworkErrorWidget(
              onRetry: () => context.read<RequestStatusBloc>().add(
                const RequestStatusEvent.fetchRequested(),
              ),
            );
          }

          final card = switch (state.approvalStatus) {
            RequestApprovalStatus.pending => PendingStatusCard(
              key: const ValueKey('pending_view'),
              requestId: state.requestId,
            ),
            RequestApprovalStatus.approved => const ApprovedStatusCard(
              key: ValueKey('approved_view'),
            ),
            RequestApprovalStatus.rejected => RejectedStatusCard(
              key: const ValueKey('rejected_view'),
              documents: state.documents,
              onResubmit: _onResubmit,
            ),
          };

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 300),
                child: card,
              ),
              if (state.approvalStatus != RequestApprovalStatus.rejected) ...[
                20.szH,
                CustomButton(
                  text: S.of(context).goToHome,
                  onPressed: () {
                    unawaited(
                      Go.offAllNamed(NamedRoutes.jobSeekerMain, arguments: 0),
                    );
                  },
                ),
              ],
            ],
          );
        },
      );
}
