import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:m_kemet/core/widgets/feedback/empty_state.dart';
import 'package:m_kemet/core/widgets/feedback/network_error_widget.dart';
import 'package:m_kemet/core/widgets/layout/responsive_card_sliver_list.dart';
import 'package:m_kemet/features/job_seeker/domain/entities/companies/company_listing_entity.dart';
import 'package:m_kemet/features/job_seeker/presentation/companies/bloc/companies_bloc.dart';
import 'package:m_kemet/features/job_seeker/presentation/companies/bloc/companies_event.dart';
import 'package:m_kemet/features/job_seeker/presentation/companies/bloc/companies_state.dart';
import 'package:m_kemet/features/job_seeker/presentation/companies/widgets/company_card.dart';
import 'package:m_kemet/features/job_seeker/presentation/shared/job_seeker_skeleton_dummies.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:material_ui/material_ui.dart';

class CompaniesSliverList extends StatelessWidget {
  final ValueChanged<CompanyListingEntity> onCompanyTap;

  const CompaniesSliverList({required this.onCompanyTap, super.key});

  @override
  Widget build(BuildContext context) =>
      BlocBuilder<CompaniesBloc, CompaniesState>(
        buildWhen: (prev, curr) =>
            prev.status != curr.status ||
            prev.failure != curr.failure ||
            prev.isLoadingMore != curr.isLoadingMore ||
            !identical(prev.companies, curr.companies),
        builder: (context, state) {
          final isLoading =
              (state.status == CompaniesStatus.initial ||
                  state.status == CompaniesStatus.loading) &&
              state.companies.isEmpty;

          if (!isLoading &&
              state.status == CompaniesStatus.failure &&
              state.companies.isEmpty) {
            return SliverFillRemaining(
              hasScrollBody: false,
              child: NetworkErrorWidget(
                onRetry: () => context.read<CompaniesBloc>().add(
                  const CompaniesEvent.fetchRequested(),
                ),
              ),
            );
          }

          if (!isLoading && state.companies.isEmpty) {
            return SliverFillRemaining(
              hasScrollBody: false,
              child: EmptyState(
                icon: Icons.business_outlined,
                title: S.of(context).noCompaniesTitle,
                subtitle: S.of(context).noCompaniesSub,
              ),
            );
          }

          final companies = isLoading
              ? JobSeekerSkeletonDummies.companyList()
              : state.companies;

          return ResponsiveCardSliverList<CompanyListingEntity>(
            items: companies,
            isLoading: isLoading,
            isLoadingMore: !isLoading && state.isLoadingMore,
            itemBuilder: (_, company, _) => CompanyCard(
              company: company,
              onTap: () => onCompanyTap(company),
            ),
          );
        },
      );
}
