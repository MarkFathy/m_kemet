import 'package:m_kemet/generated/l10n.dart';
import 'package:m_kemet/src/features/auth/domain/entities/country_entity.dart';
import 'package:m_kemet/src/features/candidate_search/presentation/widgets/filter_option_chip.dart';
import 'package:m_kemet/src/features/job_seeker/domain/entities/profession_entity.dart';
import 'package:material_ui/material_ui.dart';

class _LookupsLoadingPlaceholder extends StatelessWidget {
  const _LookupsLoadingPlaceholder();

  @override
  Widget build(BuildContext context) => const SizedBox(
    height: 36,
    child: Center(
      child: SizedBox(
        width: 20,
        height: 20,
        child: CircularProgressIndicator(strokeWidth: 2),
      ),
    ),
  );
}

class CountryFilterChips extends StatelessWidget {
  final bool isLoading;
  final List<CountryEntity> countries;
  final int? selectedId;
  final String? selectedName;
  final void Function(int? id, String? name) onChanged;

  const CountryFilterChips({
    super.key,
    required this.isLoading,
    required this.countries,
    required this.selectedId,
    required this.selectedName,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    if (isLoading && countries.isEmpty) {
      return const _LookupsLoadingPlaceholder();
    }

    final isAllSelected = selectedId == null && selectedName == null;

    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        FilterOptionChip(
          label: S.of(context).allOptions,
          isSelected: isAllSelected,
          onTap: () => onChanged(null, null),
        ),
        ...countries.map((country) {
          final isSelected =
              selectedId == country.id || selectedName == country.name;
          final displayText = country.flag != null && country.flag!.isNotEmpty
              ? '${country.flag} ${country.name}'
              : country.name;

          return FilterOptionChip(
            label: displayText,
            isSelected: isSelected,
            onTap: () => isSelected
                ? onChanged(null, null)
                : onChanged(country.id, country.name),
          );
        }),
      ],
    );
  }
}

class ProfessionFilterChips extends StatelessWidget {
  final bool isLoading;
  final List<ProfessionEntity> professions;
  final int? selectedId;
  final String? selectedName;
  final void Function(int? id, String? name) onChanged;

  const ProfessionFilterChips({
    super.key,
    required this.isLoading,
    required this.professions,
    required this.selectedId,
    required this.selectedName,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    if (isLoading && professions.isEmpty) {
      return const _LookupsLoadingPlaceholder();
    }

    final isAllSelected = selectedId == null && selectedName == null;

    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        FilterOptionChip(
          label: S.of(context).allOptions,
          isSelected: isAllSelected,
          onTap: () => onChanged(null, null),
        ),
        ...professions.map((prof) {
          final isSelected = selectedId == prof.id || selectedName == prof.name;

          return FilterOptionChip(
            label: prof.name,
            isSelected: isSelected,
            onTap: () => isSelected
                ? onChanged(null, null)
                : onChanged(prof.id, prof.name),
          );
        }),
      ],
    );
  }
}
