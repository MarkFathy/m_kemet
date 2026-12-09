import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:m_kemet/src/config/res/color_manager.dart';
import 'package:m_kemet/src/config/res/font_manager.dart';
import 'package:m_kemet/src/config/res/text_style_extensions.dart';
import 'package:m_kemet/src/core/extensions/sized_box_helper.dart';
import 'package:m_kemet/src/core/widgets/text_fields/default_text_field.dart';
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
                      color: AppColors.darkNavy,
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
                          style: getTextStyle().whiteColor.w700.s10,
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
      builder: (_) => CandidateFilterBottomSheet(
        initialFilter: cubit.state.activeFilter,
        topCountries: cubit.state.topCountries,
        popularProfessions: cubit.state.popularProfessions,
        isLoadingLookups: cubit.state.lookupsLoading,
        onApplyFilter: (newFilter) {
          cubit.add(CandidateSearchEvent.filterApplied(newFilter));
        },
      ),
    );
  }
}
