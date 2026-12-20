import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:m_kemet/src/core/extensions/context_extension.dart';
import 'package:m_kemet/src/core/extensions/sized_box_helper.dart';
import 'package:m_kemet/src/core/helpers/arab_currencies.dart';
import 'package:m_kemet/src/core/theme/color_manager.dart';
import 'package:m_kemet/src/core/widgets/buttons/custom_button.dart';
import 'package:m_kemet/src/core/widgets/inputs/default_text_field.dart';
import 'package:m_kemet/src/features/auth/domain/entities/country_entity.dart';
import 'package:m_kemet/src/features/job_seeker/domain/entities/experience_level_entity.dart';
import 'package:m_kemet/src/features/job_seeker/domain/entities/profession_entity.dart';
import 'package:m_kemet/src/features/job_seeker/domain/entities/qualification_entity.dart';
import 'package:m_kemet/src/features/job_seeker/presentation/bloc/job_seeker_profile_bloc.dart';
import 'package:m_kemet/src/features/job_seeker/presentation/bloc/job_seeker_profile_state.dart';
import 'package:material_ui/material_ui.dart';

void showProfessionSelectionSheet(
  BuildContext context, {
  required TextEditingController controller,
  required List<ProfessionEntity> professions,
}) {
  final cubit = context.read<JobSeekerProfileBloc>();

  showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    backgroundColor: context.colors.onPrimary,
    builder: (modalCtx) {
      var searchQuery = '';
      return StatefulBuilder(
        builder: (builderCtx, setModalState) {
          final filtered = professions
              .where(
                (item) =>
                    item.name.toLowerCase().contains(searchQuery.toLowerCase()),
              )
              .toList();

          return SafeArea(
            top: false,
            child: Padding(
              padding: EdgeInsets.only(
                bottom: MediaQuery.viewInsetsOf(modalCtx).bottom,
              ),
              child: Container(
                height: MediaQuery.sizeOf(modalCtx).height * 0.7,
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
                child: Column(
                  children: [
                    Container(
                      width: 40,
                      height: 4,
                      decoration: BoxDecoration(
                        color: context.colors.outline,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                    12.szH,
                    Text(
                      S.of(modalCtx).professionLabel,
                      style: context.textTheme.titleLarge?.copyWith(fontSize: 18),
                    ),
                    16.szH,
                    DefaultTextField(
                      hint: S.of(modalCtx).searchProfessionHint,
                      prefixIcon: const Icon(
                        Icons.search_rounded,
                        color: AppColors.greyColor,
                        size: 20,
                      ),
                      onChanged: (val) {
                        setModalState(() {
                          searchQuery = val ?? '';
                        });
                      },
                    ),
                    12.szH,
                    Expanded(
                      child: filtered.isEmpty
                          ? Center(
                              child: Text(
                                S.of(modalCtx).noCountryFound,
                                style: context.textTheme.bodyMedium?.copyWith(color: context.colors.onSurfaceVariant),
                              ),
                            )
                          : ListView.builder(
                              physics: const BouncingScrollPhysics(),
                              itemCount: filtered.length,
                              itemBuilder: (context, index) {
                                final item = filtered[index];
                                final isSelected = controller.text == item.name;
                                return ListTile(
                                  dense: true,
                                  contentPadding: const EdgeInsets.symmetric(
                                    horizontal: 8,
                                    vertical: 2,
                                  ),
                                  title: Text(
                                    item.name,
                                    style: isSelected
                                        ? context.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700, fontSize: 15)
                                        : context.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w500, fontSize: 15),
                                  ),
                                  trailing: isSelected
                                      ? const Icon(
                                          Icons.check_circle_rounded,
                                          color: AppColors.darkNavy,
                                        )
                                      : null,
                                  onTap: () {
                                    controller.text = item.name;
                                    if (item.id != 0) {
                                      cubit.selectProfession(item);
                                    }
                                    Navigator.pop(modalCtx);
                                  },
                                );
                              },
                            ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      );
    },
  );
}

void showExperienceLevelSelectionSheet(
  BuildContext context, {
  required TextEditingController controller,
  required List<ExperienceLevelEntity> levels,
}) {
  final cubit = context.read<JobSeekerProfileBloc>();

  showModalBottomSheet<void>(
    context: context,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    backgroundColor: context.colors.onPrimary,
    builder: (modalCtx) {
      final options = levels.isNotEmpty
          ? levels
          : [
              const ExperienceLevelEntity(id: 1, name: '< 1'),
              const ExperienceLevelEntity(id: 2, name: '1 - 5'),
              const ExperienceLevelEntity(id: 3, name: '5 - 8'),
              const ExperienceLevelEntity(id: 4, name: '8+'),
            ];

      return SafeArea(
        top: false,
        child: Container(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: context.colors.outline,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              16.szH,
              Text(
                S.of(modalCtx).experienceYearsLabel,
                style: context.textTheme.titleLarge?.copyWith(fontSize: 18),
              ),
              16.szH,
              Flexible(
                child: ListView.builder(
                  shrinkWrap: true,
                  physics: const BouncingScrollPhysics(),
                  itemCount: options.length,
                  itemBuilder: (context, index) {
                    final item = options[index];
                    final isSelected = controller.text == item.name;
                    return ListTile(
                      dense: true,
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 2,
                      ),
                      title: Text(
                        item.name,
                        style: isSelected
                            ? context.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700, fontSize: 15)
                            : context.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w500, fontSize: 15),
                      ),
                      trailing: isSelected
                          ? const Icon(
                              Icons.check_circle_rounded,
                              color: AppColors.darkNavy,
                            )
                          : null,
                      onTap: () {
                        controller.text = item.name;
                        cubit.selectExperienceLevel(item);
                        Navigator.pop(modalCtx);
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      );
    },
  );
}

void showQualificationSelectionSheet(
  BuildContext context, {
  required TextEditingController controller,
  required List<QualificationEntity> qualifications,
}) {
  final cubit = context.read<JobSeekerProfileBloc>();

  showModalBottomSheet<void>(
    context: context,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    backgroundColor: context.colors.onPrimary,
    builder: (modalCtx) => SafeArea(
      top: false,
      child: Container(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: context.colors.outline,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            16.szH,
            Text(
              S.of(modalCtx).qualificationLabel,
              style: context.textTheme.titleLarge?.copyWith(fontSize: 18),
            ),
            16.szH,
            Flexible(
              child: qualifications.isEmpty
                  ? Padding(
                      padding: const EdgeInsets.symmetric(vertical: 24),
                      child: Center(
                        child: Text(
                          S.of(modalCtx).noQualificationsAvailable,
                          style: context.textTheme.bodyMedium?.copyWith(color: context.colors.onSurfaceVariant),
                        ),
                      ),
                    )
                  : ListView.builder(
                      shrinkWrap: true,
                      physics: const BouncingScrollPhysics(),
                      itemCount: qualifications.length,
                      itemBuilder: (context, index) {
                        final item = qualifications[index];
                        final isSelected = controller.text == item.name;
                        return ListTile(
                          dense: true,
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 2,
                          ),
                          title: Text(
                            item.name,
                            style: isSelected
                                ? context.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700, fontSize: 15)
                                : context.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w500, fontSize: 15),
                          ),
                          trailing: isSelected
                              ? const Icon(
                                  Icons.check_circle_rounded,
                                  color: AppColors.darkNavy,
                                )
                              : null,
                          onTap: () {
                            controller.text = item.name;
                            cubit.selectQualification(item);
                            Navigator.pop(modalCtx);
                          },
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    ),
  );
}

void showSingleSelectionSheet(
  BuildContext context, {
  required String title,
  required List<String> options,
  required TextEditingController controller,
  void Function(String selected)? onSelected,
}) {
  showModalBottomSheet<void>(
    context: context,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    backgroundColor: context.colors.onPrimary,
    builder: (modalCtx) => SafeArea(
      top: false,
      child: Container(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: context.colors.outline,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            16.szH,
            Text(title, style: context.textTheme.titleLarge?.copyWith(fontSize: 18)),
            16.szH,
            Flexible(
              child: ListView.builder(
                shrinkWrap: true,
                physics: const BouncingScrollPhysics(),
                itemCount: options.length,
                itemBuilder: (context, index) {
                  final item = options[index];
                  final isSelected = controller.text == item;
                  return ListTile(
                    dense: true,
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 2,
                    ),
                    title: Text(
                      item,
                      style: isSelected
                          ? context.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700, fontSize: 15)
                          : context.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w500, fontSize: 15),
                    ),
                    trailing: isSelected
                        ? const Icon(
                            Icons.check_circle_rounded,
                            color: AppColors.darkNavy,
                          )
                        : null,
                    onTap: () {
                      controller.text = item;
                      onSelected?.call(item);
                      Navigator.pop(modalCtx);
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

void showTargetCountriesSelectionSheet(
  BuildContext context, {
  required TextEditingController controller,
  required List<CountryEntity> countries,
}) {
  final cubit = context.read<JobSeekerProfileBloc>();

  showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    backgroundColor: context.colors.onPrimary,
    builder: (modalCtx) {
      var searchQuery = '';
      return BlocBuilder<JobSeekerProfileBloc, JobSeekerProfileState>(
        bloc: cubit,
        buildWhen: (prev, curr) =>
            prev.selectedTargetCountries != curr.selectedTargetCountries,
        builder: (modalBlocCtx, profileState) => StatefulBuilder(
          builder: (builderCtx, setModalState) {
            final selectedCountries = profileState.selectedTargetCountries;

          final filtered = countries
              .where(
                (c) => c.name.toLowerCase().contains(searchQuery.toLowerCase()),
              )
              .toList();

          return SafeArea(
            top: false,
            child: Padding(
              padding: EdgeInsets.only(
                bottom: MediaQuery.viewInsetsOf(modalCtx).bottom,
              ),
              child: Container(
                height: MediaQuery.sizeOf(modalCtx).height * 0.75,
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
                child: Column(
                  children: [
                    Container(
                      width: 40,
                      height: 4,
                      decoration: BoxDecoration(
                        color: context.colors.outline,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                    12.szH,
                    Text(
                      S.of(modalCtx).targetCountriesLabel,
                      style: context.textTheme.titleLarge?.copyWith(fontSize: 18),
                    ),
                    16.szH,
                    DefaultTextField(
                      hint: S.of(modalCtx).searchCountryHint,
                      prefixIcon: const Icon(
                        Icons.search_rounded,
                        color: AppColors.greyColor,
                        size: 20,
                      ),
                      onChanged: (val) {
                        setModalState(() {
                          searchQuery = val ?? '';
                        });
                      },
                    ),
                    12.szH,
                    Expanded(
                      child: filtered.isEmpty
                          ? Center(
                              child: Text(
                                S.of(modalCtx).noCountryFound,
                                style: context.textTheme.bodyMedium?.copyWith(color: context.colors.onSurfaceVariant),
                              ),
                            )
                          : ListView.builder(
                              physics: const BouncingScrollPhysics(),
                              itemCount: filtered.length,
                              itemBuilder: (context, index) {
                                final item = filtered[index];
                                final isChecked = selectedCountries.any(
                                  (c) => c.id == item.id,
                                );
                                return CheckboxListTile(
                                  dense: true,
                                  contentPadding: const EdgeInsets.symmetric(
                                    horizontal: 4,
                                    vertical: 0,
                                  ),
                                  activeColor: context.colors.primary,
                                  title: Row(
                                    children: [
                                      if (item.flag != null &&
                                          item.flag!.isNotEmpty) ...[
                                        Text(
                                          item.flag!,
                                          style: const TextStyle(fontSize: 18),
                                        ),
                                        8.szW,
                                      ],
                                      Expanded(
                                        child: Text(
                                          item.name,
                                          style: isChecked
                                              ? context.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700, fontSize: 15)
                                              : context.textTheme.bodyMedium?.copyWith(
                                                  fontWeight: FontWeight.w500,
                                                  fontSize: 15,
                                                ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  value: isChecked,
                                  onChanged: (_) {
                                    cubit.toggleTargetCountry(item);
                                  },
                                );
                              },
                            ),
                    ),
                    12.szH,
                    CustomButton(
                      text: S.of(modalCtx).continueAction,
                      onPressed: () {
                        final updatedSelected =
                            cubit.state.selectedTargetCountries;
                        controller.text = updatedSelected
                            .map((c) => c.name)
                            .join(', ');
                        Navigator.pop(modalCtx);
                      },
                      backgroundColor: context.colors.primary,
                      textStyle: context.textTheme.titleMedium?.copyWith(color: context.colors.onPrimary, fontWeight: FontWeight.w700),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
      );
    },
  );
}

void showCurrencySelectionSheet(
  BuildContext context, {
  required ArabCurrency selectedCurrency,
  required ValueChanged<ArabCurrency> onSelected,
}) {
  final isArabic = Localizations.localeOf(context).languageCode == 'ar';

  showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    backgroundColor: context.colors.onPrimary,
    builder: (modalCtx) {
      var searchQuery = '';
      return StatefulBuilder(
        builder: (builderCtx, setModalState) {
          final q = searchQuery.trim().toLowerCase();
          final filtered = ArabCurrencies.all.where((c) {
            if (q.isEmpty) return true;
            return c.nameAr.contains(q) ||
                c.nameEn.toLowerCase().contains(q) ||
                c.countryAr.contains(q) ||
                c.countryEn.toLowerCase().contains(q) ||
                c.code.toLowerCase().contains(q);
          }).toList();

          return SafeArea(
            top: false,
            child: Padding(
              padding: EdgeInsets.only(
                bottom: MediaQuery.viewInsetsOf(modalCtx).bottom,
              ),
              child: Container(
                height: MediaQuery.sizeOf(modalCtx).height * 0.7,
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
                child: Column(
                  children: [
                    Container(
                      width: 40,
                      height: 4,
                      decoration: BoxDecoration(
                        color: context.colors.outline,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                    12.szH,
                    Text(
                      S.of(modalCtx).salaryCurrencyLabel,
                      style: context.textTheme.titleLarge?.copyWith(fontSize: 18),
                    ),
                    16.szH,
                    DefaultTextField(
                      hint: S.of(modalCtx).searchCurrencyHint,
                      prefixIcon: const Icon(
                        Icons.search_rounded,
                        color: AppColors.greyColor,
                      ),
                      onChanged: (val) =>
                          setModalState(() => searchQuery = val ?? ''),
                    ),
                    12.szH,
                    Expanded(
                      child: filtered.isEmpty
                          ? Center(
                              child: Text(
                                S.of(modalCtx).noCountryFound,
                                style: context.textTheme.bodyMedium?.copyWith(
                                  color: context.colors.onSurfaceVariant,
                                ),
                              ),
                            )
                          : ListView.separated(
                              itemCount: filtered.length,
                              separatorBuilder: (_, _) => const Divider(
                                height: 1,
                                color: AppColors.dividerGrey,
                              ),
                              itemBuilder: (_, index) {
                                final item = filtered[index];
                                final isSelected =
                                    item.code == selectedCurrency.code;
                                return ListTile(
                                  leading: Text(
                                    item.flag,
                                    style: const TextStyle(fontSize: 22),
                                  ),
                                  title: Text(
                                    item.localizedName(isArabic: isArabic),
                                    style: isSelected
                                        ? context.textTheme.titleMedium
                                              ?.copyWith(
                                                fontWeight: FontWeight.w700,
                                                fontSize: 15,
                                              )
                                        : context.textTheme.bodyMedium
                                              ?.copyWith(
                                                fontWeight: FontWeight.w500,
                                                fontSize: 15,
                                              ),
                                  ),
                                  subtitle: Text(
                                    '${item.localizedCountry(isArabic: isArabic)} • ${item.code}',
                                    style: context.textTheme.bodySmall
                                        ?.copyWith(
                                          color:
                                              context.colors.onSurfaceVariant,
                                        ),
                                  ),
                                  trailing: isSelected
                                      ? Icon(
                                          Icons.check_circle_rounded,
                                          color: context.colors.primary,
                                        )
                                      : null,
                                  onTap: () {
                                    onSelected(item);
                                    Navigator.pop(modalCtx);
                                  },
                                );
                              },
                            ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      );
    },
  );
}
