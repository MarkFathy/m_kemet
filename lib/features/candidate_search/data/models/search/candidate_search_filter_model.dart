import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:m_kemet/features/candidate_search/domain/entities/search/candidate_search_filter_entity.dart';

part 'candidate_search_filter_model.freezed.dart';

@Freezed(fromJson: false, toJson: false)
abstract class CandidateSearchFilterModel with _$CandidateSearchFilterModel {
  const CandidateSearchFilterModel._();

  const factory CandidateSearchFilterModel({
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
  }) = _CandidateSearchFilterModel;

  factory CandidateSearchFilterModel.fromEntity(
    CandidateSearchFilterEntity entity,
  ) => CandidateSearchFilterModel(
    searchQuery: entity.searchQuery,
    countryId: entity.countryId,
    countryName: entity.countryName,
    professionId: entity.professionId,
    professionName: entity.professionName,
    gender: entity.gender,
    isValidPassport: entity.isValidPassport,
    experienceLevelId: entity.experienceLevelId,
    experienceYears: entity.experienceYears,
    qualificationId: entity.qualificationId,
  );

  Map<String, dynamic> toQueryParams() {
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
