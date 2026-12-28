import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:m_kemet/core/extensions/context_extension.dart';
import 'package:m_kemet/core/navigation/named_routes.dart';
import 'package:m_kemet/core/navigation/navigator.dart';
import 'package:m_kemet/core/theme/app_sizes.dart';
import 'package:m_kemet/core/widgets/buttons/scroll_to_top_button.dart';
import 'package:m_kemet/features/job_seeker/domain/entities/companies/company_listing_entity.dart';
import 'package:m_kemet/features/job_seeker/presentation/companies/bloc/companies_bloc.dart';
import 'package:m_kemet/features/job_seeker/presentation/companies/bloc/companies_event.dart';
import 'package:m_kemet/features/job_seeker/presentation/companies/widgets/companies_header.dart';
import 'package:m_kemet/features/job_seeker/presentation/companies/widgets/companies_sliver_list.dart';
import 'package:material_ui/material_ui.dart';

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
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.paddingOf(context).bottom;

    return Stack(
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
              const SliverPadding(
                padding: EdgeInsets.only(top: AppPadding.pH12, bottom: 16),
                sliver: SliverToBoxAdapter(child: CompaniesHeader()),
              ),
              CompaniesSliverList(onCompanyTap: _openCompanyDetail),
              const SliverToBoxAdapter(child: SizedBox(height: 100)),
            ],
          ),
        ),
        PositionedDirectional(
          bottom: bottomInset > 0 ? bottomInset : 12,
          end: 16,
          child: ScrollToTopButton(
            visibleListenable: _showBackToTop,
            onPressed: _scrollToTop,
          ),
        ),
      ],
    );
  }
}
