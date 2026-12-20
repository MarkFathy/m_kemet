import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:m_kemet/src/core/extensions/context_extension.dart';
import 'package:m_kemet/src/core/extensions/sized_box_helper.dart';
import 'package:m_kemet/src/core/theme/color_manager.dart';
import 'package:m_kemet/src/core/widgets/inputs/default_text_field.dart';
import 'package:m_kemet/src/features/candidate_search/presentation/bloc/candidate_search_bloc.dart';
import 'package:m_kemet/src/features/candidate_search/presentation/bloc/candidate_search_event.dart';
import 'package:m_kemet/src/features/candidate_search/presentation/bloc/candidate_search_state.dart';
import 'package:m_kemet/src/features/candidate_search/presentation/widgets/candidate_filter_bottom_sheet.dart';
import 'package:material_ui/material_ui.dart';

class CandidateSearchBar extends StatelessWidget {
  final TextEditingController controller;

  const CandidateSearchBar({super.key, required this.controller});

  @override
  Widget build(BuildContext context) =>
      BlocSelector<CandidateSearchBloc, CandidateSearchState, int>(
        selector: (state) => state.activeFilter.activeFilterCount,
        builder: (context, filterCount) => Row(
          children: [
            Expanded(
              child: DefaultTextField(
                controller: controller,
                hint: S.of(context).searchCandidateHint,
                prefixIcon: const Icon(
                  Icons.search_rounded,
                  color: AppColors.greyColor,
                  size: 20,
                ),
                onChanged: (val) {
                  context.read<CandidateSearchBloc>().add(
                    CandidateSearchEvent.queryChanged(val ?? ''),
                  );
                },
              ),
            ),
            10.szW,
            InkWell(
              onTap: () => _openFilterBottomSheet(context),
              borderRadius: BorderRadius.circular(8),
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: context.colors.primary,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Icon(
                      Icons.tune_rounded,
                      color: AppColors.whiteColor,
                      size: 22,
                    ),
                  ),
                  if (filterCount > 0)
                    Positioned(
                      top: -4,
                      right: -4,
                      child: Container(
                        padding: const EdgeInsets.all(5),
                        decoration: const BoxDecoration(
                          color: AppColors.errorRed,
                          shape: BoxShape.circle,
                        ),
                        child: Text(
                          '$filterCount',
                          style: context.textTheme.labelSmall?.copyWith(
                            color: context.colors.onPrimary,
                            fontWeight: FontWeight.w700,
                            fontSize: 10,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      );

  void _openFilterBottomSheet(BuildContext context) {
    final cubit = context.read<CandidateSearchBloc>();
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.transparentColor,
      builder: (_) => BlocProvider<CandidateSearchBloc>.value(
        value: cubit,
        child: BlocBuilder<CandidateSearchBloc, CandidateSearchState>(
          buildWhen: (prev, curr) =>
              prev.topCountries != curr.topCountries ||
              prev.popularProfessions != curr.popularProfessions ||
              prev.lookupsLoading != curr.lookupsLoading ||
              prev.activeFilter != curr.activeFilter,
          builder: (sheetCtx, state) => CandidateFilterBottomSheet(
            initialFilter: state.activeFilter,
            topCountries: state.topCountries,
            popularProfessions: state.popularProfessions,
            isLoadingLookups: state.lookupsLoading,
            onApplyFilter: (newFilter) {
              cubit.add(CandidateSearchEvent.filterApplied(newFilter));
            },
          ),
        ),
      ),
    );
  }
}
