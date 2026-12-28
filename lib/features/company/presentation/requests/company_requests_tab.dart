import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:m_kemet/core/extensions/context_extension.dart';
import 'package:m_kemet/core/theme/app_sizes.dart';
import 'package:m_kemet/features/company/presentation/requests/bloc/company_requests_bloc.dart';
import 'package:m_kemet/features/company/presentation/requests/bloc/company_requests_state.dart';
import 'package:m_kemet/features/company/presentation/requests/widgets/company_requests_sliver_list.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:material_ui/material_ui.dart';

class RequestsTab extends StatelessWidget {
  const RequestsTab({super.key});

  @override
  Widget build(BuildContext context) => RefreshIndicator(
    onRefresh: () => context.read<CompanyRequestsBloc>().fetch(isRefresh: true),
    color: context.colors.primary,
    child: CustomScrollView(
      physics: const AlwaysScrollableScrollPhysics(
        parent: BouncingScrollPhysics(),
      ),
      slivers: [
        SliverPadding(
          padding: const EdgeInsets.only(top: AppPadding.pH12, bottom: 16),
          sliver: SliverToBoxAdapter(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    S.of(context).requestsTitle,
                    overflow: TextOverflow.ellipsis,
                    style: context.textTheme.titleLarge,
                  ),
                ),
                BlocSelector<CompanyRequestsBloc, CompanyRequestsState, int>(
                  selector: (state) => state.requests.length,
                  builder: (context, count) {
                    if (count == 0) return const SizedBox.shrink();
                    return Container(
                      margin: const EdgeInsetsDirectional.only(start: 8),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: context.colors.secondaryContainer,
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Text(
                        S.of(context).requestsCountBadge(count),
                        style: context.textTheme.labelMedium,
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
        const CompanyRequestsSliverList(),
        const SliverToBoxAdapter(child: SizedBox(height: 100)),
      ],
    ),
  );
}
