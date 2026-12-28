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
}
