import 'package:freezed_annotation/freezed_annotation.dart';

part 'candidate_search_filter_entity.freezed.dart';

@freezed
abstract class CandidateSearchFilterEntity with _$CandidateSearchFilterEntity {
  const CandidateSearchFilterEntity._();

  const factory CandidateSearchFilterEntity({
    @Default('') String searchQuery,
    int? countryId,
    String? countryName,
    int? professionId,
    String? professionName,
    String? gender,
    bool? isValidPassport,
    int? experienceLevelId,
    String? experienceYears,
    int? qualificationId,
  }) = _CandidateSearchFilterEntity;

  bool get hasActiveFilters =>
      searchQuery.trim().isNotEmpty ||
      countryId != null ||
      (countryName != null &&
          countryName!.isNotEmpty &&
          countryName != 'الكل') ||
      professionId != null ||
      (professionName != null &&
          professionName!.isNotEmpty &&
          professionName != 'الكل') ||
      (gender != null && gender!.isNotEmpty && gender != 'الكل') ||
      isValidPassport != null ||
      experienceLevelId != null ||
      (experienceYears != null && experienceYears!.isNotEmpty) ||
      qualificationId != null;

  int get activeFilterCount {
    var count = 0;
    if (countryId != null ||
        (countryName != null &&
            countryName!.isNotEmpty &&
            countryName != 'الكل')) {
      count++;
    }
    if (professionId != null ||
        (professionName != null &&
            professionName!.isNotEmpty &&
            professionName != 'الكل')) {
      count++;
    }
    if (gender != null && gender!.isNotEmpty && gender != 'الكل') count++;
    if (isValidPassport != null) count++;
    if (experienceLevelId != null ||
        (experienceYears != null && experienceYears!.isNotEmpty)) {
      count++;
    }
    if (qualificationId != null) count++;
    return count;
  }

  Map<String, dynamic> toFilterQueryParams() {
    final params = <String, dynamic>{};
    if (searchQuery.trim().isNotEmpty) {
      params['keyword'] = searchQuery.trim();
      params['search'] = searchQuery.trim();
      params['q'] = searchQuery.trim();
    }
    if (countryId != null) {
      params['country_id'] = countryId;
    }
    if (countryName != null &&
        countryName!.isNotEmpty &&
        countryName != 'الكل') {
      params['country'] = countryName;
    }
    if (professionId != null) {
      params['profession_id'] = professionId;
    }
    if (professionName != null &&
        professionName!.isNotEmpty &&
        professionName != 'الكل') {
      params['profession'] = professionName;
    }
    if (gender != null && gender!.isNotEmpty && gender != 'الكل') {
      params['gender'] = gender;
      if (gender == 'ذكر' || gender == 'male') {
        params['gender_id'] = 1;
      } else if (gender == 'أنثى' || gender == 'female') {
        params['gender_id'] = 2;
      }
    }
    if (isValidPassport != null) {
      params['passport_status'] = isValidPassport! ? 1 : 0;
      params['is_valid_passport'] = isValidPassport! ? 1 : 0;
      params['has_passport'] = isValidPassport! ? 1 : 0;
    }
    if (experienceLevelId != null) {
      params['experience_level_id'] = experienceLevelId;
    }
    if (qualificationId != null) {
      params['qualification_id'] = qualificationId;
    }
    return params;
  }
}
