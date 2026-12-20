import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:m_kemet/src/core/extensions/context_extension.dart';
import 'package:m_kemet/src/core/extensions/sized_box_helper.dart';
import 'package:m_kemet/src/core/navigation/named_routes.dart';
import 'package:m_kemet/src/core/navigation/navigator.dart';
import 'package:m_kemet/src/core/responsive/responsive.dart';
import 'package:m_kemet/src/core/theme/app_sizes.dart';
import 'package:m_kemet/src/core/theme/color_manager.dart';
import 'package:m_kemet/src/core/widgets/feedback/empty_state.dart';
import 'package:m_kemet/src/core/widgets/feedback/network_error_widget.dart';
import 'package:m_kemet/src/core/widgets/skeleton/skeleton_dummies.dart';
import 'package:m_kemet/src/features/job_seeker/domain/entities/company_listing_entity.dart';
import 'package:m_kemet/src/features/job_seeker/presentation/bloc/companies_bloc.dart';
import 'package:m_kemet/src/features/job_seeker/presentation/bloc/companies_event.dart';
import 'package:m_kemet/src/features/job_seeker/presentation/bloc/companies_state.dart';
import 'package:m_kemet/src/features/job_seeker/presentation/widgets/companies/company_card.dart';
import 'package:m_kemet/src/features/notifications/presentation/widgets/notification_bell_button.dart';
import 'package:material_ui/material_ui.dart';
import 'package:skeletonizer/skeletonizer.dart';

class JobSeekerCompaniesTab extends StatefulWidget {
  const JobSeekerCompaniesTab({super.key});

  @override
  State<JobSeekerCompaniesTab> createState() => _JobSeekerCompaniesTabState();
}

class _JobSeekerCompaniesTabState extends State<JobSeekerCompaniesTab> {
  late final ScrollController _scrollController;
  final ValueNotifier<bool> _showBackToTop = ValueNotifier<bool>(false);

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController()..addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController
      ..removeListener(_onScroll)
      ..dispose();
    _showBackToTop.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (!_scrollController.hasClients) return;
    if (!_scrollController.position.hasContentDimensions) return;

    if (_isBottom) {
      context.read<CompaniesBloc>().add(
        const CompaniesEvent.loadMoreRequested(),
      );
    }

    final shouldShow = _scrollController.offset > 300;
    if (shouldShow != _showBackToTop.value) {
      _showBackToTop.value = shouldShow;
    }
  }

  bool get _isBottom {
    if (!_scrollController.hasClients) return false;
    final maxScroll = _scrollController.position.maxScrollExtent;
    final currentScroll = _scrollController.offset;
    return currentScroll >= (maxScroll - 250);
  }

  void _scrollToTop() {
    if (_scrollController.hasClients) {
      unawaited(
        _scrollController.animateTo(
          0,
          duration: const Duration(milliseconds: 500),
          curve: Curves.easeOutCubic,
        ),
      );
    }
  }

  Future<void> _openCompanyDetail(CompanyListingEntity company) async {
    final result = await Go.toNamed(
      NamedRoutes.companyDetail,
      arguments: company,
    );
    if (mounted && result == true) {
      unawaited(context.read<CompaniesBloc>().fetch(isRefresh: true));
    }
  }

  @override
  Widget build(BuildContext context) => Stack(
    children: [
      RefreshIndicator(
        onRefresh: () => context.read<CompaniesBloc>().fetch(isRefresh: true),
        color: context.colors.primary,
        child: CustomScrollView(
          controller: _scrollController,
          physics: const AlwaysScrollableScrollPhysics(
            parent: BouncingScrollPhysics(),
          ),
          slivers: [
            SliverPadding(
              padding: const EdgeInsets.only(top: AppPadding.pH12),
              sliver: SliverToBoxAdapter(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [_buildHeader(), 16.szH],
                ),
              ),
            ),
            _buildCompaniesList(),
            const SliverToBoxAdapter(child: SizedBox(height: 100)),
          ],
        ),
      ),
      _buildScrollToTopButton(),
    ],
  );

  Widget _buildHeader() => BlocSelector<CompaniesBloc, CompaniesState, int?>(
    selector: (state) => state.totalCompanies ??
        (state.companies.isNotEmpty ? state.companies.length : null),
    builder: (context, totalCount) => Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Row(
            children: [
              Flexible(
                child: Text(
                  S.of(context).companiesTitle,
                  overflow: TextOverflow.ellipsis,
                  style: context.textTheme.titleLarge,
                ),
              ),
              if (totalCount != null && totalCount > 0) ...[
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
                    S.of(context).companiesCountBadge(totalCount),
                    style: context.textTheme.labelMedium,
                  ),
                ),
              ],
            ],
          ),
        ),
        8.szW,
        const NotificationBellButton(),
      ],
    ),
  );

  Widget _buildCompaniesList() => BlocBuilder<CompaniesBloc, CompaniesState>(
    buildWhen: (prev, curr) =>
        prev.status != curr.status ||
        prev.errorMessage != curr.errorMessage ||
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
          ? SkeletonDummies.companyList()
          : state.companies;
      final isTablet = Responsive.isTabletOrWider(
        MediaQuery.sizeOf(context).width,
      );
      final rowCount = isTablet ? (companies.length + 1) ~/ 2 : companies.length;
      final showFooter = !isLoading && state.isLoadingMore;

      return Skeletonizer.sliver(
        enabled: isLoading,
        child: SliverList(
          delegate: SliverChildBuilderDelegate((context, index) {
            if (index >= rowCount) {
              return const Padding(
                padding: EdgeInsets.symmetric(vertical: 20),
                child: Center(
                  child: SizedBox(
                    width: 24,
                    height: 24,
                    child: CircularProgressIndicator(
                      strokeWidth: 2.5,
                      valueColor: AlwaysStoppedAnimation<Color>(
                        AppColors.darkNavy,
                      ),
                    ),
                  ),
                ),
              );
            }

            final bottomGap = index == rowCount - 1 ? 0.0 : 14.0;

            if (!isTablet) {
              final company = companies[index];
              return Padding(
                padding: EdgeInsets.only(bottom: bottomGap),
                child: CompanyCard(
                  company: company,
                  onTap: () => _openCompanyDetail(company),
                ),
              );
            }

            final firstIndex = index * 2;
            final secondIndex = firstIndex + 1;
            return Padding(
              padding: EdgeInsets.only(bottom: bottomGap),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: CompanyCard(
                      company: companies[firstIndex],
                      onTap: () => _openCompanyDetail(companies[firstIndex]),
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: secondIndex < companies.length
                        ? CompanyCard(
                            company: companies[secondIndex],
                            onTap: () =>
                                _openCompanyDetail(companies[secondIndex]),
                          )
                        : const SizedBox.shrink(),
                  ),
                ],
              ),
            );
          }, childCount: rowCount + (showFooter ? 1 : 0)),
        ),
      );
    },
  );

  Widget _buildScrollToTopButton() => ValueListenableBuilder<bool>(
    valueListenable: _showBackToTop,
    builder: (context, show, child) {
      final bottomInset = MediaQuery.paddingOf(context).bottom;
      return PositionedDirectional(
        bottom: bottomInset > 0 ? bottomInset : 12,
        end: 16,
        child: AnimatedScale(
          scale: show ? 1.0 : 0.0,
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeOutBack,
          child: AnimatedOpacity(
            opacity: show ? 1.0 : 0.0,
            duration: const Duration(milliseconds: 200),
            child: Material(
              color: AppColors.transparentColor,
              child: InkWell(
                onTap: show ? _scrollToTop : null,
                customBorder: const CircleBorder(),
                child: Container(
                  width: 46,
                  height: 46,
                  decoration: const BoxDecoration(
                    color: AppColors.darkNavy,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.keyboard_arrow_up_rounded,
                    color: AppColors.whiteColor,
                    size: 28,
                  ),
                ),
              ),
            ),
          ),
        ),
      );
    },
  );
}
