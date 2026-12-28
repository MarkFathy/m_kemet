import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:m_kemet/features/job_seeker/domain/entities/profile/update_candidate_profile_params.dart';

part 'candidate_profile_update_request_model.freezed.dart';

@Freezed(fromJson: false, toJson: false)
abstract class CandidateProfileUpdateRequestModel
    with _$CandidateProfileUpdateRequestModel {
  const CandidateProfileUpdateRequestModel._();

  const factory CandidateProfileUpdateRequestModel({
    String? name,
    String? birthDate,
    int? genderId,
    int? currentCountryId,
    int? qualificationId,
    String? qualification,
    String? subSpecialization,
    int? experienceYears,
    int? experienceLevelId,
    String? expectedSalary,
    List<String>? languages,
    List<String>? skills,
    String? summary,
    int? professionId,
    List<int>? targetCountryIds,
  }) = _CandidateProfileUpdateRequestModel;

  factory CandidateProfileUpdateRequestModel.fromParams(
    UpdateCandidateProfileParams params,
  ) => CandidateProfileUpdateRequestModel(
    name: params.name,
    birthDate: params.birthDate,
    genderId: params.genderId,
    currentCountryId: params.currentCountryId,
    qualificationId: params.qualificationId,
    qualification: params.qualification,
    subSpecialization: params.subSpecialization,
    experienceYears: params.experienceYears,
    experienceLevelId: params.experienceLevelId,
    expectedSalary: params.expectedSalary,
    languages: params.languages,
    skills: params.skills,
    summary: params.summary,
    professionId: params.professionId,
    targetCountryIds: params.targetCountryIds,
  );

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    if (name != null && name!.isNotEmpty) data['name'] = name;
    if (birthDate != null && birthDate!.isNotEmpty) {
      data['birth_date'] = birthDate;
    }
    if (genderId != null) data['gender_id'] = genderId;
    if (currentCountryId != null) data['current_country_id'] = currentCountryId;
    if (qualificationId != null) data['qualification_id'] = qualificationId;
    if (qualification != null && qualification!.isNotEmpty) {
      data['qualification'] = qualification;
    }
    if (subSpecialization != null && subSpecialization!.isNotEmpty) {
      data['sub_specialization'] = subSpecialization;
    }
    if (experienceYears != null) data['experience_years'] = experienceYears;
    if (experienceLevelId != null) {
      data['experience_level_id'] = experienceLevelId;
    }
    if (expectedSalary != null && expectedSalary!.trim().isNotEmpty) {
      data['expected_salary'] = expectedSalary!.trim();
    }
    if (languages != null && languages!.isNotEmpty) {
      data['languages'] = languages;
    }
    if (skills != null && skills!.isNotEmpty) data['skills'] = skills;
    if (summary != null && summary!.isNotEmpty) data['summary'] = summary;
    if (professionId != null) data['profession_id'] = professionId;
    if (targetCountryIds != null && targetCountryIds!.isNotEmpty) {
      data['target_country_ids'] = targetCountryIds;
    }
    return data;
  }
}
