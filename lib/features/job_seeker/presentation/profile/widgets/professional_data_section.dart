import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:m_kemet/core/extensions/context_extension.dart';
import 'package:m_kemet/core/widgets/inputs/default_text_field.dart';
import 'package:m_kemet/features/job_seeker/domain/entities/lookups/experience_level_entity.dart';
import 'package:m_kemet/features/job_seeker/domain/entities/lookups/qualification_entity.dart';
import 'package:m_kemet/features/job_seeker/domain/utils/arab_currencies.dart';
import 'package:m_kemet/features/job_seeker/presentation/profile/bloc/job_seeker_profile_bloc.dart';
import 'package:m_kemet/features/job_seeker/presentation/profile/bloc/job_seeker_profile_event.dart';
import 'package:m_kemet/features/job_seeker/presentation/profile/bloc/job_seeker_profile_state.dart';
import 'package:m_kemet/features/job_seeker/presentation/profile/widgets/salary_currency_field.dart';
import 'package:m_kemet/features/job_seeker/presentation/profile/widgets/searchable_single_select_sheet.dart';
import 'package:m_kemet/features/job_seeker/presentation/profile/widgets/selection_picker_field.dart';
import 'package:m_kemet/features/job_seeker/presentation/profile/widgets/target_countries_sheet.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:m_kemet/shared/domain/entities/profession_entity.dart';
import 'package:material_ui/material_ui.dart';

class ProfessionalDataSection extends StatelessWidget {
  final TextEditingController professionController;
  final TextEditingController specializationController;
  final TextEditingController experienceYearsController;
  final TextEditingController qualificationController;
  final TextEditingController languagesController;
  final TextEditingController skillsController;
  final TextEditingController previousExperienceController;
  final TextEditingController expectedSalaryController;
  final ArabCurrency selectedCurrency;
  final ValueChanged<ArabCurrency> onCurrencySelected;
  final TextEditingController targetCountriesController;

  const ProfessionalDataSection({
    required this.professionController,
    required this.specializationController,
    required this.experienceYearsController,
    required this.qualificationController,
    required this.languagesController,
    required this.skillsController,
    required this.previousExperienceController,
    required this.expectedSalaryController,
    required this.selectedCurrency,
    required this.onCurrencySelected,
    required this.targetCountriesController,
    super.key,
  });

  List<String> _parseCommaSeparated(String? raw) {
    if (raw == null || raw.trim().isEmpty) return const [];
    return raw
        .split(RegExp(r'[,،\n]'))
        .map((e) => e.trim())
        .where((e) => e.isNotEmpty)
        .toSet()
        .toList();
  }

  @override
  Widget build(BuildContext context) =>
      BlocBuilder<JobSeekerProfileBloc, JobSeekerProfileState>(
        buildWhen: (previous, current) =>
            !identical(previous.professions, current.professions) ||
            !identical(previous.experienceLevels, current.experienceLevels) ||
            !identical(previous.qualifications, current.qualifications) ||
            !identical(previous.countries, current.countries),
        builder: (context, state) {
          final s = S.of(context);
          final bloc = context.read<JobSeekerProfileBloc>();

          final experienceOptions = state.experienceLevels.isNotEmpty
              ? state.experienceLevels
              : const [
                  ExperienceLevelEntity(id: 1, name: '< 1'),
                  ExperienceLevelEntity(id: 2, name: '1 - 5'),
                  ExperienceLevelEntity(id: 3, name: '5 - 8'),
                  ExperienceLevelEntity(id: 4, name: '8+'),
                ];

          return Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            decoration: BoxDecoration(
              color: context.colors.onPrimary,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: context.colors.outline),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 16,
              children: [
                Row(
                  spacing: 8,
                  children: [
                    Icon(
                      Icons.work_outline_rounded,
                      color: context.colors.primary,
                      size: 22,
                    ),
                    Expanded(
                      child: Text(
                        s.professionalSectionTitle,
                        style: context.textTheme.titleMedium,
                      ),
                    ),
                  ],
                ),
                SelectionPickerField(
                  controller: professionController,
                  label: s.professionLabel,
                  hint: s.professionHint,
                  prefixIcon: Icons.engineering_outlined,
                  onTap: () => showSearchableSingleSelectSheet<ProfessionEntity>(
                    context,
                    title: s.professionLabel,
                    items: state.professions,
                    searchHint: s.searchProfessionHint,
                    emptyText: s.noSearchResultsFound,
                    labelBuilder: (item) => item.name,
                    isSelected: (item) =>
                        professionController.text == item.name,
                    onSelected: (item) {
                      professionController.text = item.name;
                      if (item.id != 0) {
                        bloc.add(JobSeekerProfileEvent.professionSelected(item));
                      }
                    },
                  ),
                ),
                DefaultTextField(
                  controller: specializationController,
                  label: s.specializationLabel,
                  hint: s.specializationHint,
                  prefixIcon: Icon(
                    Icons.category_outlined,
                    color: context.colors.onSurfaceVariant,
                    size: 20,
                  ),
                ),
                SelectionPickerField(
                  controller: experienceYearsController,
                  label: s.experienceYearsLabel,
                  hint: s.experienceYearsHint,
                  prefixIcon: Icons.history_toggle_off_rounded,
                  onTap: () =>
                      showSearchableSingleSelectSheet<ExperienceLevelEntity>(
                        context,
                        title: s.experienceYearsLabel,
                        items: experienceOptions,
                        showSearch: false,
                        labelBuilder: (item) => item.name,
                        isSelected: (item) =>
                            experienceYearsController.text == item.name,
                        onSelected: (item) {
                          experienceYearsController.text = item.name;
                          bloc.add(
                            JobSeekerProfileEvent.experienceLevelSelected(item),
                          );
                        },
                      ),
                ),
                SelectionPickerField(
                  controller: qualificationController,
                  label: s.qualificationLabel,
                  hint: s.qualificationHint,
                  prefixIcon: Icons.school_outlined,
                  onTap: () =>
                      showSearchableSingleSelectSheet<QualificationEntity>(
                        context,
                        title: s.qualificationLabel,
                        items: state.qualifications,
                        showSearch: false,
                        emptyText: s.noQualificationsAvailable,
                        labelBuilder: (item) => item.name,
                        isSelected: (item) =>
                            qualificationController.text == item.name,
                        onSelected: (item) {
                          qualificationController.text = item.name;
                          bloc.add(
                            JobSeekerProfileEvent.qualificationSelected(item),
                          );
                        },
                      ),
                ),
                DefaultTextField(
                  controller: languagesController,
                  label: s.languagesLabel,
                  hint: s.languagesHint,
                  prefixIcon: Icon(
                    Icons.translate_rounded,
                    color: context.colors.onSurfaceVariant,
                    size: 20,
                  ),
                  onChanged: (val) => bloc.add(
                    JobSeekerProfileEvent.languagesChanged(
                      _parseCommaSeparated(val),
                    ),
                  ),
                ),
                DefaultTextField(
                  controller: skillsController,
                  label: s.skillsLabel,
                  hint: s.skillsHint,
                  prefixIcon: Icon(
                    Icons.star_outline_rounded,
                    color: context.colors.onSurfaceVariant,
                    size: 20,
                  ),
                  onChanged: (val) => bloc.add(
                    JobSeekerProfileEvent.skillsChanged(
                      _parseCommaSeparated(val),
                    ),
                  ),
                ),
                DefaultTextField(
                  controller: previousExperienceController,
                  label: s.previousExperienceLabel,
                  hint: s.previousExperienceHint,
                  inputType: TextInputType.multiline,
                  maxLines: 3,
                  prefixIcon: Icon(
                    Icons.description_outlined,
                    color: context.colors.onSurfaceVariant,
                    size: 20,
                  ),
                ),
                SalaryCurrencyField(
                  controller: expectedSalaryController,
                  selectedCurrency: selectedCurrency,
                  onCurrencySelected: onCurrencySelected,
                ),
                SelectionPickerField(
                  controller: targetCountriesController,
                  label: s.targetCountriesLabel,
                  hint: s.targetCountriesHint,
                  prefixIcon: Icons.travel_explore_rounded,
                  onTap: () => showTargetCountriesSheet(
                    context,
                    controller: targetCountriesController,
                    countries: state.countries,
                  ),
                ),
              ],
            ),
          );
        },
      );
}
