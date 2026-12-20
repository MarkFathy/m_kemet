import 'package:m_kemet/generated/l10n.dart';
import 'package:m_kemet/src/core/extensions/context_extension.dart';
import 'package:m_kemet/src/core/extensions/sized_box_helper.dart';
import 'package:m_kemet/src/core/theme/color_manager.dart';
import 'package:m_kemet/src/core/widgets/buttons/custom_button.dart';
import 'package:m_kemet/src/features/auth/domain/entities/country_entity.dart';
import 'package:m_kemet/src/features/candidate_search/domain/entities/candidate_search_filter_entity.dart';
import 'package:m_kemet/src/features/candidate_search/presentation/widgets/candidate_filter_chips.dart';
import 'package:m_kemet/src/features/candidate_search/presentation/widgets/filter_option_chip.dart';
import 'package:m_kemet/src/features/job_seeker/domain/entities/profession_entity.dart';
import 'package:material_ui/material_ui.dart';

class CandidateFilterBottomSheet extends StatefulWidget {
  final CandidateSearchFilterEntity initialFilter;
  final List<CountryEntity> topCountries;
  final List<ProfessionEntity> popularProfessions;
  final bool isLoadingLookups;
  final ValueChanged<CandidateSearchFilterEntity> onApplyFilter;

  const CandidateFilterBottomSheet({
    super.key,
    required this.initialFilter,
    required this.topCountries,
    required this.popularProfessions,
    required this.onApplyFilter,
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
    final maxSheetHeight = MediaQuery.sizeOf(context).height * 0.88;

    return SafeArea(
      top: false,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxHeight: maxSheetHeight),
        child: Container(
          decoration: const BoxDecoration(
            color: AppColors.whiteColor,
            borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Handle Bar
                Center(
                  child: Container(
                    width: 44,
                    height: 5,
                    decoration: BoxDecoration(
                      color: AppColors.lightGrey,
                      borderRadius: BorderRadius.circular(3),
                    ),
                  ),
                ),

                16.szH,

                // Header Title & Reset Button
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        const Icon(
                          Icons.tune_rounded,
                          color: AppColors.darkNavy,
                          size: 20,
                        ),
                        8.szW,
                        Text(
                          S.of(context).filterTitle,
                          style: context.textTheme.titleLarge?.copyWith(fontSize: 18),
                        ),
                      ],
                    ),
                    TextButton(
                      onPressed: _reset,
                      child: Text(
                        S.of(context).resetFilters,
                        style: context.textTheme.titleSmall?.copyWith(color: context.colors.onSurfaceVariant),
                      ),
                    ),
                  ],
                ),

                16.szH,

                // 1. Top Countries Filter
                _buildSectionTitle(S.of(context).topCountriesTitle),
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

                // 2. Popular Professions Filter
                _buildSectionTitle(S.of(context).popularProfessionsTitle),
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

                // 3. Gender Filter
                _buildSectionTitle(S.of(context).genderLabel),
                8.szH,
                Row(
                  children: [
                    FilterOptionChip(
                      label: S.of(context).allOptions,
                      isExpanded: true,
                      isSelected:
                          _selectedGender == null ||
                          _selectedGender == S.of(context).allOptions ||
                          _selectedGender == 'الكل',
                      onTap: () => setState(() => _selectedGender = null),
                    ),
                    10.szW,
                    FilterOptionChip(
                      label: S.of(context).male,
                      isExpanded: true,
                      isSelected:
                          _selectedGender == 'ذكر' || _selectedGender == 'male',
                      onTap: () => setState(() => _selectedGender = 'ذكر'),
                    ),
                    10.szW,
                    FilterOptionChip(
                      label: S.of(context).female,
                      isExpanded: true,
                      isSelected:
                          _selectedGender == 'أنثى' ||
                          _selectedGender == 'female',
                      onTap: () => setState(() => _selectedGender = 'أنثى'),
                    ),
                  ],
                ),

                18.szH,

                // 4. Passport Status Filter
                _buildSectionTitle(S.of(context).passportStatusLabel),
                8.szH,
                Row(
                  children: [
                    FilterOptionChip(
                      label: S.of(context).allOptions,
                      isExpanded: true,
                      isSelected: _selectedPassportStatus == null,
                      onTap: () =>
                          setState(() => _selectedPassportStatus = null),
                    ),
                    10.szW,
                    FilterOptionChip(
                      label: S.of(context).validPassport,
                      isExpanded: true,
                      isSelected: _selectedPassportStatus ?? false,
                      onTap: () =>
                          setState(() => _selectedPassportStatus = true),
                    ),
                    10.szW,
                    FilterOptionChip(
                      label: S.of(context).invalidPassport,
                      isExpanded: true,
                      isSelected: _selectedPassportStatus == false,
                      onTap: () =>
                          setState(() => _selectedPassportStatus = false),
                    ),
                  ],
                ),

                24.szH,

                // Apply Button
                CustomButton(
                  text: S.of(context).applyFilters,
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

  Widget _buildSectionTitle(String title) =>
      Text(title, style: context.textTheme.labelLarge);
}
