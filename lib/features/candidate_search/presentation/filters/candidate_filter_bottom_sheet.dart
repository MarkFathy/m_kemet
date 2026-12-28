import 'package:m_kemet/core/extensions/context_extension.dart';
import 'package:m_kemet/core/extensions/sized_box_helper.dart';
import 'package:m_kemet/core/theme/app_sizes.dart';
import 'package:m_kemet/core/widgets/buttons/custom_button.dart';
import 'package:m_kemet/core/widgets/sheets/bottom_sheet_drag_handle.dart';
import 'package:m_kemet/features/candidate_search/domain/entities/search/candidate_search_filter_entity.dart';
import 'package:m_kemet/features/candidate_search/presentation/filters/candidate_filter_chips.dart';
import 'package:m_kemet/features/candidate_search/presentation/filters/filter_option_chip.dart';
import 'package:m_kemet/features/candidate_search/presentation/shared/candidate_display_mapper.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:m_kemet/shared/domain/entities/country_entity.dart';
import 'package:m_kemet/shared/domain/entities/profession_entity.dart';
import 'package:material_ui/material_ui.dart';

class CandidateFilterBottomSheet extends StatefulWidget {
  final CandidateSearchFilterEntity initialFilter;
  final List<CountryEntity> topCountries;
  final List<ProfessionEntity> popularProfessions;
  final bool isLoadingLookups;
  final ValueChanged<CandidateSearchFilterEntity> onApplyFilter;

  const CandidateFilterBottomSheet({
    required this.initialFilter,
    required this.topCountries,
    required this.popularProfessions,
    required this.onApplyFilter,
    super.key,
    this.isLoadingLookups = false,
  });

  @override
  State<CandidateFilterBottomSheet> createState() =>
      _CandidateFilterBottomSheetState();
}

class _CandidateFilterBottomSheetState
    extends State<CandidateFilterBottomSheet> {
  int? _selectedCountryId;
  String? _selectedCountryName;
  int? _selectedProfessionId;
  String? _selectedProfessionName;
  String? _selectedGender;
  bool? _selectedPassportStatus;

  @override
  void initState() {
    super.initState();
    _selectedCountryId = widget.initialFilter.countryId;
    _selectedCountryName = widget.initialFilter.countryName;
    _selectedProfessionId = widget.initialFilter.professionId;
    _selectedProfessionName = widget.initialFilter.professionName;
    _selectedGender = widget.initialFilter.gender;
    _selectedPassportStatus = widget.initialFilter.isValidPassport;
  }

  void _reset() {
    setState(() {
      _selectedCountryId = null;
      _selectedCountryName = null;
      _selectedProfessionId = null;
      _selectedProfessionName = null;
      _selectedGender = null;
      _selectedPassportStatus = null;
    });
  }

  void _apply() {
    final updated = CandidateSearchFilterEntity(
      searchQuery: widget.initialFilter.searchQuery,
      countryId: _selectedCountryId,
      countryName: _selectedCountryName,
      professionId: _selectedProfessionId,
      professionName: _selectedProfessionName,
      gender: _selectedGender,
      isValidPassport: _selectedPassportStatus,
      experienceLevelId: widget.initialFilter.experienceLevelId,
      experienceYears: widget.initialFilter.experienceYears,
      qualificationId: widget.initialFilter.qualificationId,
    );
    widget.onApplyFilter(updated);
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final maxSheetHeight = MediaQuery.sizeOf(context).height * 0.88;

    return SafeArea(
      top: false,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxHeight: maxSheetHeight),
        child: Container(
          decoration: BoxDecoration(
            color: context.colors.onPrimary,
            borderRadius: const BorderRadius.vertical(
              top: Radius.circular(AppCircular.r20),
            ),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Center(
                  child: BottomSheetDragHandle(width: 44, height: 5),
                ),
                16.szH,
                Row(
                  spacing: 8,
                  children: [
                    Icon(
                      Icons.tune_rounded,
                      color: context.colors.primary,
                      size: 20,
                    ),
                    Expanded(
                      child: Text(
                        s.filterTitle,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: context.textTheme.titleLarge,
                      ),
                    ),
                    TextButton(
                      onPressed: _reset,
                      child: Text(
                        s.resetFilters,
                        style: context.textTheme.titleSmall?.copyWith(
                          color: context.colors.onSurfaceVariant,
                        ),
                      ),
                    ),
                  ],
                ),
                16.szH,
                _FilterSectionTitle(title: s.topCountriesTitle),
                8.szH,
                CountryFilterChips(
                  isLoading: widget.isLoadingLookups,
                  countries: widget.topCountries,
                  selectedId: _selectedCountryId,
                  selectedName: _selectedCountryName,
                  onChanged: (id, name) => setState(() {
                    _selectedCountryId = id;
                    _selectedCountryName = name;
                  }),
                ),
                18.szH,
                _FilterSectionTitle(title: s.popularProfessionsTitle),
                8.szH,
                ProfessionFilterChips(
                  isLoading: widget.isLoadingLookups,
                  professions: widget.popularProfessions,
                  selectedId: _selectedProfessionId,
                  selectedName: _selectedProfessionName,
                  onChanged: (id, name) => setState(() {
                    _selectedProfessionId = id;
                    _selectedProfessionName = name;
                  }),
                ),
                18.szH,
                _FilterSectionTitle(title: s.genderLabel),
                8.szH,
                Row(
                  spacing: 10,
                  children: [
                    FilterOptionChip(
                      label: s.allOptions,
                      isExpanded: true,
                      isSelected: CandidateFilterDisplay.isAllSelection(
                        _selectedGender,
                        s,
                      ),
                      onTap: () => setState(() => _selectedGender = null),
                    ),
                    FilterOptionChip(
                      label: s.male,
                      isExpanded: true,
                      isSelected: CandidateFilterDisplay.isMale(
                        _selectedGender,
                      ),
                      onTap: () => setState(() => _selectedGender = 'ذكر'),
                    ),
                    FilterOptionChip(
                      label: s.female,
                      isExpanded: true,
                      isSelected: CandidateFilterDisplay.isFemale(
                        _selectedGender,
                      ),
                      onTap: () => setState(() => _selectedGender = 'أنثى'),
                    ),
                  ],
                ),
                18.szH,
                _FilterSectionTitle(title: s.passportStatusLabel),
                8.szH,
                Row(
                  spacing: 10,
                  children: [
                    FilterOptionChip(
                      label: s.allOptions,
                      isExpanded: true,
                      isSelected: _selectedPassportStatus == null,
                      onTap: () =>
                          setState(() => _selectedPassportStatus = null),
                    ),
                    FilterOptionChip(
                      label: s.validPassport,
                      isExpanded: true,
                      isSelected: _selectedPassportStatus ?? false,
                      onTap: () =>
                          setState(() => _selectedPassportStatus = true),
                    ),
                    FilterOptionChip(
                      label: s.invalidPassport,
                      isExpanded: true,
                      isSelected: _selectedPassportStatus == false,
                      onTap: () =>
                          setState(() => _selectedPassportStatus = false),
                    ),
                  ],
                ),
                24.szH,
                CustomButton(
                  text: s.applyFilters,
                  onPressed: _apply,
                ),
                12.szH,
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _FilterSectionTitle extends StatelessWidget {
  final String title;

  const _FilterSectionTitle({required this.title});

  @override
  Widget build(BuildContext context) =>
      Text(title, style: context.textTheme.labelLarge);
}
