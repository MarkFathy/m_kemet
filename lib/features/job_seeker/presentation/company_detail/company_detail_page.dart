import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:m_kemet/core/di/service_locator.dart';
import 'package:m_kemet/core/extensions/context_extension.dart';
import 'package:m_kemet/core/extensions/sized_box_helper.dart';
import 'package:m_kemet/core/theme/app_sizes.dart';
import 'package:m_kemet/core/theme/responsive.dart';
import 'package:m_kemet/core/theme/status_bar_and_orientations_theme.dart';
import 'package:m_kemet/core/widgets/buttons/custom_back_button.dart';
import 'package:m_kemet/core/widgets/feedback/custom_snack_bar.dart';
import 'package:m_kemet/core/widgets/feedback/network_error_widget.dart';
import 'package:m_kemet/core/widgets/layout/internet_restore_listener.dart';
import 'package:m_kemet/features/job_seeker/domain/entities/companies/company_listing_entity.dart';
import 'package:m_kemet/features/job_seeker/presentation/company_detail/bloc/company_detail_bloc.dart';
import 'package:m_kemet/features/job_seeker/presentation/company_detail/bloc/company_detail_state.dart';
import 'package:m_kemet/features/job_seeker/presentation/company_detail/widgets/company_detail_action_bar.dart';
import 'package:m_kemet/features/job_seeker/presentation/company_detail/widgets/company_detail_header_card.dart';
import 'package:m_kemet/features/job_seeker/presentation/company_detail/widgets/company_detail_info_card.dart';
import 'package:m_kemet/features/job_seeker/presentation/company_detail/widgets/company_detail_location_card.dart';
import 'package:m_kemet/features/job_seeker/presentation/shared/job_seeker_l10n_mapper.dart';
import 'package:m_kemet/features/job_seeker/presentation/shared/job_seeker_skeleton_dummies.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:material_ui/material_ui.dart';
import 'package:skeletonizer/skeletonizer.dart';

class CompanyDetailPage extends StatelessWidget {
  final int companyId;
  final CompanyListingEntity? initialCompany;

  CompanyDetailPage({required CompanyListingEntity company, super.key})
    : companyId = company.id,
      initialCompany = company;

  const CompanyDetailPage.byId({required this.companyId, super.key})
    : initialCompany = null;

  @override
  Widget build(BuildContext context) => BlocProvider<CompanyDetailBloc>(
    create: (_) {
      final bloc = sl<CompanyDetailBloc>(
        param1: companyId,
        param2: initialCompany,
      );
      unawaited(bloc.fetchDetail());
      return bloc;
    },
    child: const _CompanyDetailView(),
  );
}

class _CompanyDetailView extends StatefulWidget {
  const _CompanyDetailView();

  @override
  State<_CompanyDetailView> createState() => _CompanyDetailViewState();
}

class _CompanyDetailViewState extends State<_CompanyDetailView>
    with InternetRestoreListener {
  @override
  void initState() {
    super.initState();
    listenForInternetRestore(
      () => unawaited(
        context.read<CompanyDetailBloc>().fetchDetail(isRefresh: true),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final horizontalPadding = Responsive.contentHorizontalPadding(
      MediaQuery.sizeOf(context).width,
    );
    final detailBloc = context.read<CompanyDetailBloc>();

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
                    vertical: AppPadding.pH12,
                  ),
                  child: Row(
                    spacing: 8,
                    children: [
                      const CustomBackButton(),
                      Expanded(
                        child: Text(
                          S.of(context).companyDetailsTitle,
                          style: context.textTheme.titleLarge,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: MultiBlocListener(
                    listeners: [
                      BlocListener<CompanyDetailBloc, CompanyDetailState>(
                        listenWhen: (previous, current) =>
                            previous.status != current.status &&
                            current.status == CompanyDetailStatus.failure &&
                            current.company != null &&
                            current.failure != null,
                        listener: (context, state) {
                          CustomSnackBar.showError(
                            context,
                            message: state.failure!.toLocalizedMessage(
                              context,
                            ),
                          );
                        },
                      ),
                      BlocListener<CompanyDetailBloc, CompanyDetailState>(
                        listenWhen: (previous, current) =>
                            !previous.applySuccess && current.applySuccess,
                        listener: (context, state) {
                          CustomSnackBar.showSuccess(
                            context,
                            message: S.of(context).applyToCompanySuccess,
                          );
                        },
                      ),
                      BlocListener<CompanyDetailBloc, CompanyDetailState>(
                        listenWhen: (previous, current) =>
                            previous.applyFailure != current.applyFailure &&
                            current.applyFailure != null,
                        listener: (context, state) {
                          CustomSnackBar.showError(
                            context,
                            message: state.applyFailure!.toLocalizedMessage(
                              context,
                            ),
                          );
                        },
                      ),
                    ],
                    child: BlocBuilder<CompanyDetailBloc, CompanyDetailState>(
                      buildWhen: (prev, curr) =>
                          prev.status != curr.status ||
                          prev.company != curr.company,
                      builder: (context, state) {
                        final isLoading =
                            state.status == CompanyDetailStatus.loading ||
                            state.status == CompanyDetailStatus.initial;

                        if (!isLoading &&
                            state.status == CompanyDetailStatus.failure &&
                            state.company == null) {
                          return NetworkErrorWidget(
                            onRetry: () => unawaited(detailBloc.fetchDetail()),
                          );
                        }

                        final company = isLoading
                            ? JobSeekerSkeletonDummies.company
                            : state.company;
                        if (company == null) {
                          return NetworkErrorWidget(
                            onRetry: () => unawaited(detailBloc.fetchDetail()),
                          );
                        }

                        return RefreshIndicator(
                          onRefresh: () =>
                              detailBloc.fetchDetail(isRefresh: true),
                          color: context.colors.primary,
                          child: SingleChildScrollView(
                            physics: const AlwaysScrollableScrollPhysics(
                              parent: BouncingScrollPhysics(),
                            ),
                            padding: const EdgeInsets.only(bottom: 24),
                            child: Skeletonizer(
                              enabled: isLoading,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  CompanyDetailHeaderCard(company: company),
                                  if (company.hasOpportunityDetails) ...[
                                    16.szH,
                                    CompanyDetailInfoCard(company: company),
                                  ],
                                  if (company.hasLocationDetails) ...[
                                    16.szH,
                                    CompanyDetailLocationCard(company: company),
                                  ],
                                  if (!company.hasOpportunityDetails &&
                                      !company.hasLocationDetails) ...[
                                    16.szH,
                                    const _NoAdditionalDetailsCard(),
                                  ],
                                  24.szH,
                                  const CompanyDetailActionBar(),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _NoAdditionalDetailsCard extends StatelessWidget {
  const _NoAdditionalDetailsCard();

  @override
  Widget build(BuildContext context) => Container(
    width: double.infinity,
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: context.colors.onPrimary,
      borderRadius: BorderRadius.circular(12),
      border: Border.all(color: context.colors.outline),
    ),
    child: Row(
      spacing: 12,
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: context.colors.surfaceContainerLow,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(
            Icons.info_outline_rounded,
            color: context.colors.onSurfaceVariant,
            size: 20,
          ),
        ),
        Expanded(
          child: Text(
            S.of(context).companyNoAdditionalDetails,
            style: context.textTheme.labelLarge?.copyWith(
              color: context.colors.onSurfaceVariant,
              fontWeight: FontWeight.w500,
              height: 1.4,
            ),
          ),
        ),
      ],
    ),
  );
}
