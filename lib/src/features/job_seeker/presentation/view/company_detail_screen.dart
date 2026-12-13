import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:m_kemet/src/config/res/app_sizes.dart';
import 'package:m_kemet/src/config/res/color_manager.dart';
import 'package:m_kemet/src/config/res/font_manager.dart';
import 'package:m_kemet/src/config/res/text_style_extensions.dart';
import 'package:m_kemet/src/core/extensions/sized_box_helper.dart';
import 'package:m_kemet/src/core/services/service_locator/service_locator.dart';
import 'package:m_kemet/src/core/widgets/app_scaffold.dart';
import 'package:m_kemet/src/core/widgets/buttons/custom_back_button.dart';
import 'package:m_kemet/src/core/widgets/custom_snack_bar.dart';
import 'package:m_kemet/src/core/widgets/internet_restore_listener.dart';
import 'package:m_kemet/src/core/widgets/network_error_widget.dart';
import 'package:m_kemet/src/core/widgets/shimmer/shimmer.dart';
import 'package:m_kemet/src/features/job_seeker/domain/entities/company_listing_entity.dart';
import 'package:m_kemet/src/features/job_seeker/presentation/bloc/company_detail_bloc.dart';
import 'package:m_kemet/src/features/job_seeker/presentation/bloc/company_detail_state.dart';
import 'package:m_kemet/src/features/job_seeker/presentation/widgets/companies/company_detail_action_bar.dart';
import 'package:m_kemet/src/features/job_seeker/presentation/widgets/companies/company_detail_header_card.dart';
import 'package:m_kemet/src/features/job_seeker/presentation/widgets/companies/company_detail_info_card.dart';
import 'package:m_kemet/src/features/job_seeker/presentation/widgets/companies/company_detail_location_card.dart';
import 'package:material_ui/material_ui.dart';

class CompanyDetailScreen extends StatefulWidget {
  final int companyId;
  final CompanyListingEntity? initialCompany;

  CompanyDetailScreen({required CompanyListingEntity company, super.key})
    : companyId = company.id,
      initialCompany = company;

  const CompanyDetailScreen.byId({required this.companyId, super.key})
    : initialCompany = null;

  @override
  State<CompanyDetailScreen> createState() => _CompanyDetailScreenState();
}

class _CompanyDetailScreenState extends State<CompanyDetailScreen>
    with InternetRestoreListener {
  late final CompanyDetailBloc _detailBloc;

  @override
  void initState() {
    super.initState();
    _detailBloc = sl<CompanyDetailBloc>(
      param1: widget.companyId,
      param2: widget.initialCompany,
    );
    unawaited(_detailBloc.fetchDetail());
    listenForInternetRestore(
      () => unawaited(_detailBloc.fetchDetail(isRefresh: true)),
    );
  }

  @override
  void dispose() {
    unawaited(_detailBloc.close());
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => BlocProvider<CompanyDetailBloc>.value(
    value: _detailBloc,
    child: AppScaffold(
      safeTop: true,
      backgroundColor: AppColors.pageBg,
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: AppPadding.pH12),
            child: Row(
              children: [
                const CustomBackButton(),
                8.szW,
                Expanded(
                  child: Text(
                    S.of(context).companyDetailsTitle,
                    style: getTextStyle().darkNavy.w700.s20,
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
                      current.errorMessage != null,
                  listener: (context, state) {
                    CustomSnackBar.showError(
                      context,
                      message: state.errorMessage!,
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
                      previous.applyErrorMessage != current.applyErrorMessage &&
                      current.applyErrorMessage != null,
                  listener: (context, state) {
                    CustomSnackBar.showError(
                      context,
                      message: state.applyErrorMessage!,
                    );
                  },
                ),
              ],
              child: BlocBuilder<CompanyDetailBloc, CompanyDetailState>(
                builder: (context, state) {
                if (state.status == CompanyDetailStatus.loading ||
                    state.status == CompanyDetailStatus.initial) {
                  return const SingleChildScrollView(
                    physics: BouncingScrollPhysics(),
                    child: CompanyDetailShimmer(),
                  );
                }

                if (state.status == CompanyDetailStatus.failure &&
                    state.company == null) {
                  return NetworkErrorWidget(
                    onRetry: () => unawaited(_detailBloc.fetchDetail()),
                  );
                }

                final company = state.company;
                if (company == null) {
                  return NetworkErrorWidget(
                    onRetry: () => unawaited(_detailBloc.fetchDetail()),
                  );
                }

                return RefreshIndicator(
                  onRefresh: () => _detailBloc.fetchDetail(isRefresh: true),
                  color: AppColors.darkNavy,
                  child: SingleChildScrollView(
                    physics: const AlwaysScrollableScrollPhysics(
                      parent: BouncingScrollPhysics(),
                    ),
                    padding: const EdgeInsets.only(bottom: 24),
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
                          _buildNoAdditionalDetailsCard(context),
                        ],
                        24.szH,
                        const CompanyDetailActionBar(),
                      ],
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
  );

  Widget _buildNoAdditionalDetailsCard(BuildContext context) => Container(
    width: double.infinity,
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: AppColors.whiteColor,
      borderRadius: BorderRadius.circular(12),
      border: Border.all(color: AppColors.borderGrey),
    ),
    child: Row(
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: AppColors.chipBg,
            borderRadius: BorderRadius.circular(10),
          ),
          child: const Icon(
            Icons.info_outline_rounded,
            color: AppColors.greyColor,
            size: 20,
          ),
        ),
        12.szW,
        Expanded(
          child: Text(
            S.of(context).companyNoAdditionalDetails,
            style: getTextStyle().greyColor.w500.s13.copyWith(height: 1.4),
          ),
        ),
      ],
    ),
  );
}
