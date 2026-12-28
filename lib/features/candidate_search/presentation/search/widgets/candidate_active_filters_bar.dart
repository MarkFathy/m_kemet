import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:m_kemet/core/extensions/context_extension.dart';
import 'package:m_kemet/features/candidate_search/domain/entities/search/candidate_search_filter_entity.dart';
import 'package:m_kemet/features/candidate_search/presentation/search/bloc/candidate_search_bloc.dart';
import 'package:m_kemet/features/candidate_search/presentation/search/bloc/candidate_search_event.dart';
import 'package:m_kemet/features/candidate_search/presentation/search/bloc/candidate_search_state.dart';
import 'package:m_kemet/features/candidate_search/presentation/shared/candidate_display_mapper.dart';
import 'package:m_kemet/generated/l10n.dart';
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

          final s = S.of(context);
          return Padding(
            padding: const EdgeInsets.only(top: 12),
            child: Row(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      spacing: 6,
                      children: [
                        if (!CandidateFilterDisplay.isAllSelection(
                          activeFilter.countryName,
                          s,
                        ))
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
                        if (!CandidateFilterDisplay.isAllSelection(
                          activeFilter.professionName,
                          s,
                        ))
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
                        if (!CandidateFilterDisplay.isAllSelection(
                          activeFilter.gender,
                          s,
                        ))
                          _ActiveFilterChip(
                            label: CandidateFilterDisplay.genderLabel(
                              activeFilter.gender!,
                              s,
                            ),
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
                                ? s.validPassport
                                : s.invalidPassport,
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
                const SizedBox(width: 6),
                TextButton(
                  style: TextButton.styleFrom(
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    minimumSize: Size.zero,
                    visualDensity: VisualDensity.compact,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 6,
                    ),
                  ),
                  onPressed: () => context.read<CandidateSearchBloc>().add(
                    const CandidateSearchEvent.filterReset(),
                  ),
                  child: Text(
                    s.resetFilters,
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
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
    decoration: BoxDecoration(
      color: context.colors.secondaryContainer,
      borderRadius: BorderRadius.circular(999),
    ),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      spacing: 4,
      children: [
        Text(label, style: context.textTheme.labelMedium),
        InkWell(
          onTap: onRemove,
          child: Icon(
            Icons.close_rounded,
            size: 14,
            color: context.colors.onSurfaceVariant,
          ),
        ),
      ],
    ),
  );
}
