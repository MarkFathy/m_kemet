import 'package:freezed_annotation/freezed_annotation.dart';

part 'update_candidate_profile_params.freezed.dart';

@freezed
abstract class UpdateCandidateProfileParams
    with _$UpdateCandidateProfileParams {
  const factory UpdateCandidateProfileParams({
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
  }) = _UpdateCandidateProfileParams;
}
