import 'package:freezed_annotation/freezed_annotation.dart';

part 'candidate_filter_entity.freezed.dart';

@freezed
abstract class CandidateFilterEntity with _$CandidateFilterEntity {
  const CandidateFilterEntity._();

  const factory CandidateFilterEntity({
    @Default('') String searchQuery,
    String? country,
    String? profession,
    String? experienceYears,
    String? qualification,
    String? language,
    String? gender,
    int? minAge,
    int? maxAge,
    bool? isValidPassport,
    String? travelAvailability,
  }) = _CandidateFilterEntity;

  bool get hasActiveFilters =>
      searchQuery.isNotEmpty ||
      (country != null && country!.isNotEmpty) ||
      (profession != null && profession!.isNotEmpty) ||
      (experienceYears != null && experienceYears!.isNotEmpty) ||
      (qualification != null && qualification!.isNotEmpty) ||
      (language != null && language!.isNotEmpty) ||
      (gender != null && gender!.isNotEmpty) ||
      minAge != null ||
      maxAge != null ||
      isValidPassport != null ||
      (travelAvailability != null && travelAvailability!.isNotEmpty);
}
