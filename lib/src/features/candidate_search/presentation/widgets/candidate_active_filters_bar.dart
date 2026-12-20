import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:m_kemet/src/core/extensions/context_extension.dart';
import 'package:m_kemet/src/core/extensions/sized_box_helper.dart';
import 'package:m_kemet/src/core/theme/color_manager.dart';
import 'package:m_kemet/src/features/candidate_search/domain/entities/candidate_search_filter_entity.dart';
import 'package:m_kemet/src/features/candidate_search/presentation/bloc/candidate_search_bloc.dart';
import 'package:m_kemet/src/features/candidate_search/presentation/bloc/candidate_search_event.dart';
import 'package:m_kemet/src/features/candidate_search/presentation/bloc/candidate_search_state.dart';
import 'package:material_ui/material_ui.dart';

class CandidateActiveFiltersBar extends StatelessWidget {
  const CandidateActiveFiltersBar({super.key});

  @override
  Widget build(BuildContext context) =>
      BlocSelector<
        CandidateSearchBloc,
        CandidateSearchState,
        CandidateSearchFilterEntity
      >(
        selector: (state) => state.activeFilter,
        builder: (context, activeFilter) {
          if (!activeFilter.hasActiveFilters ||
              activeFilter.activeFilterCount == 0) {
            return const SizedBox.shrink();
          }

          return Padding(
            padding: const EdgeInsets.only(top: 12),
            child: Row(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        if (activeFilter.countryName != null &&
                            activeFilter.countryName != 'الكل' &&
                            activeFilter.countryName !=
                                S.of(context).allOptions)
                          _ActiveFilterChip(
                            label: activeFilter.countryName!,
                            onRemove: () {
                              final updated = activeFilter.copyWith(
                                countryId: null,
                                countryName: null,
                              );
                              context.read<CandidateSearchBloc>().add(
                                CandidateSearchEvent.filterApplied(updated),
                              );
                            },
                          ),
                        if (activeFilter.professionName != null &&
                            activeFilter.professionName != 'الكل' &&
                            activeFilter.professionName !=
                                S.of(context).allOptions)
                          _ActiveFilterChip(
                            label: activeFilter.professionName!,
                            onRemove: () {
                              final updated = activeFilter.copyWith(
                                professionId: null,
                                professionName: null,
                              );
                              context.read<CandidateSearchBloc>().add(
                                CandidateSearchEvent.filterApplied(updated),
                              );
                            },
                          ),
                        if (activeFilter.gender != null &&
                            activeFilter.gender != 'الكل' &&
                            activeFilter.gender != S.of(context).allOptions)
                          _ActiveFilterChip(
                            label:
                                (activeFilter.gender == 'ذكر' ||
                                    activeFilter.gender == 'male')
                                ? S.of(context).male
                                : ((activeFilter.gender == 'أنثى' ||
                                          activeFilter.gender == 'female')
                                      ? S.of(context).female
                                      : activeFilter.gender!),
                            onRemove: () {
                              final updated = activeFilter.copyWith(
                                gender: null,
                              );
                              context.read<CandidateSearchBloc>().add(
                                CandidateSearchEvent.filterApplied(updated),
                              );
                            },
                          ),
                        if (activeFilter.isValidPassport != null)
                          _ActiveFilterChip(
                            label: activeFilter.isValidPassport!
                                ? S.of(context).validPassport
                                : S.of(context).invalidPassport,
                            onRemove: () {
                              final updated = activeFilter.copyWith(
                                isValidPassport: null,
                              );
                              context.read<CandidateSearchBloc>().add(
                                CandidateSearchEvent.filterApplied(updated),
                              );
                            },
                          ),
                      ],
                    ),
                  ),
                ),
                TextButton(
                  onPressed: () => context.read<CandidateSearchBloc>().add(
                    const CandidateSearchEvent.filterReset(),
                  ),
                  child: Text(
                    S.of(context).resetFilters,
                    style: context.textTheme.labelMedium?.copyWith(
                      color: context.colors.onSurfaceVariant,
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      );
}

class _ActiveFilterChip extends StatelessWidget {
  final String label;
  final VoidCallback onRemove;

  const _ActiveFilterChip({required this.label, required this.onRemove});

  @override
  Widget build(BuildContext context) => Container(
    margin: const EdgeInsetsDirectional.only(end: 6),
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
    decoration: BoxDecoration(
      color: context.colors.secondaryContainer,
      borderRadius: BorderRadius.circular(999),
    ),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(label, style: context.textTheme.labelMedium),
        4.szW,
        InkWell(
          onTap: onRemove,
          child: const Icon(
            Icons.close_rounded,
            size: 14,
            color: AppColors.greyColor,
          ),
        ),
      ],
    ),
  );
}
