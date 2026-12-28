import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:m_kemet/core/extensions/context_extension.dart';
import 'package:m_kemet/core/theme/app_sizes.dart';
import 'package:m_kemet/core/widgets/inputs/default_text_field.dart';
import 'package:m_kemet/features/candidate_search/presentation/filters/candidate_filter_bottom_sheet.dart';
import 'package:m_kemet/features/candidate_search/presentation/search/bloc/candidate_search_bloc.dart';
import 'package:m_kemet/features/candidate_search/presentation/search/bloc/candidate_search_event.dart';
import 'package:m_kemet/features/candidate_search/presentation/search/bloc/candidate_search_state.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:material_ui/material_ui.dart';

class CandidateSearchBar extends StatelessWidget {
  final TextEditingController controller;

  const CandidateSearchBar({required this.controller, super.key});

  @override
  Widget build(BuildContext context) => IntrinsicHeight(
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 8,
      children: [
        Expanded(
          child: DefaultTextField(
            controller: controller,
            enableShake: false,
            hint: S.of(context).searchCandidateHint,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 14,
              vertical: 12,
            ),
            prefixIconConstraints: const BoxConstraints(
              minWidth: 44,
              minHeight: 48,
            ),
            prefixIcon: Icon(
              Icons.search_rounded,
              color: context.colors.onSurfaceVariant,
              size: 20,
            ),
            onChanged: (val) {
              context.read<CandidateSearchBloc>().add(
                CandidateSearchEvent.queryChanged(val ?? ''),
              );
            },
          ),
        ),
        AspectRatio(
          aspectRatio: 1,
          child: InkWell(
            onTap: () => _openFilterBottomSheet(context),
            borderRadius: BorderRadius.circular(AppCircular.r8),
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                DecoratedBox(
                  decoration: BoxDecoration(
                    color: context.colors.primary,
                    borderRadius: BorderRadius.circular(AppCircular.r8),
                  ),
                  child: Center(
                    child: Icon(
                      Icons.tune_rounded,
                      color: context.colors.onPrimary,
                      size: 22,
                    ),
                  ),
                ),
                const PositionedDirectional(
                  top: -9,
                  start: -4,
                  child: _FilterCountBadge(),
                ),
              ],
            ),
          ),
        ),
      ],
    ),
  );

  void _openFilterBottomSheet(BuildContext context) {
    final bloc = context.read<CandidateSearchBloc>();
    unawaited(
      showModalBottomSheet<void>(
        context: context,
        isScrollControlled: true,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(AppCircular.r20),
          ),
        ),
        backgroundColor: context.colors.onPrimary,
        builder: (_) => BlocProvider<CandidateSearchBloc>.value(
          value: bloc,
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
                bloc.add(CandidateSearchEvent.filterApplied(newFilter));
              },
            ),
          ),
        ),
      ),
    );
  }
}

class _FilterCountBadge extends StatelessWidget {
  const _FilterCountBadge();

  @override
  Widget build(BuildContext context) =>
      BlocSelector<CandidateSearchBloc, CandidateSearchState, int>(
        selector: (state) => state.activeFilter.activeFilterCount,
        builder: (context, filterCount) {
          if (filterCount <= 0) return const SizedBox.shrink();
          return Container(
            padding: const EdgeInsets.all(5),
            decoration: BoxDecoration(
              color: context.colors.error,
              shape: BoxShape.circle,
            ),
            child: Text(
              '$filterCount',
              style: context.textTheme.labelSmall?.copyWith(
                color: context.colors.onPrimary,
                fontWeight: FontWeight.w700,
              ),
            ),
          );
        },
      );
}
