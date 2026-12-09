import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:m_kemet/src/config/res/color_manager.dart';
import 'package:m_kemet/src/config/res/font_manager.dart';
import 'package:m_kemet/src/config/res/text_style_extensions.dart';
import 'package:m_kemet/src/core/extensions/sized_box_helper.dart';
import 'package:m_kemet/src/core/widgets/buttons/custom_button.dart';
import 'package:m_kemet/src/core/widgets/text_fields/default_text_field.dart';
import 'package:m_kemet/src/features/auth/domain/entities/country_entity.dart';
import 'package:m_kemet/src/features/job_seeker/domain/entities/experience_level_entity.dart';
import 'package:m_kemet/src/features/job_seeker/domain/entities/profession_entity.dart';
import 'package:m_kemet/src/features/job_seeker/domain/entities/qualification_entity.dart';
import 'package:m_kemet/src/features/job_seeker/presentation/bloc/job_seeker_profile_bloc.dart';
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
    backgroundColor: AppColors.whiteColor,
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
                        color: AppColors.borderGrey,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                    12.szH,
                    Text(
                      S.of(modalCtx).professionLabel,
                      style: getTextStyle().darkNavy.w700.s18,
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
                                style: getTextStyle().greyColor.w400.s14,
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
                                        ? getTextStyle().darkNavy.w700.s15
                                        : getTextStyle().darkNavy.w500.s15,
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
    backgroundColor: AppColors.whiteColor,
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
                  color: AppColors.borderGrey,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              16.szH,
              Text(
                S.of(modalCtx).experienceYearsLabel,
                style: getTextStyle().darkNavy.w700.s18,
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
                            ? getTextStyle().darkNavy.w700.s15
                            : getTextStyle().darkNavy.w500.s15,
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
    backgroundColor: AppColors.whiteColor,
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
                color: AppColors.borderGrey,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            16.szH,
            Text(
              S.of(modalCtx).qualificationLabel,
              style: getTextStyle().darkNavy.w700.s18,
            ),
            16.szH,
            Flexible(
              child: qualifications.isEmpty
                  ? Padding(
                      padding: const EdgeInsets.symmetric(vertical: 24),
                      child: Center(
                        child: Text(
                          S.of(modalCtx).noQualificationsAvailable,
                          style: getTextStyle().greyColor.w400.s14,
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
                                ? getTextStyle().darkNavy.w700.s15
                                : getTextStyle().darkNavy.w500.s15,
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
    backgroundColor: AppColors.whiteColor,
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
                color: AppColors.borderGrey,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            16.szH,
            Text(title, style: getTextStyle().darkNavy.w700.s18),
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
                          ? getTextStyle().darkNavy.w700.s15
                          : getTextStyle().darkNavy.w500.s15,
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
    backgroundColor: AppColors.whiteColor,
    builder: (modalCtx) {
      var searchQuery = '';
      return StatefulBuilder(
        builder: (builderCtx, setModalState) {
          final selectedCountries = cubit.state.selectedTargetCountries;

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
                        color: AppColors.borderGrey,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                    12.szH,
                    Text(
                      S.of(modalCtx).targetCountriesLabel,
                      style: getTextStyle().darkNavy.w700.s18,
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
                                style: getTextStyle().greyColor.w400.s14,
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
                                  activeColor: AppColors.darkNavy,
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
                                              ? getTextStyle().darkNavy.w700.s15
                                              : getTextStyle()
                                                    .darkNavy
                                                    .w500
                                                    .s15,
                                        ),
                                      ),
                                    ],
                                  ),
                                  value: isChecked,
                                  onChanged: (_) {
                                    cubit.toggleTargetCountry(item);
                                    setModalState(() {});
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
                      backgroundColor: AppColors.darkNavy,
                      textStyle: getTextStyle().whiteColor.w700.s16,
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
