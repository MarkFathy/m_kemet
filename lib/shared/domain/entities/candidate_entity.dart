import 'package:freezed_annotation/freezed_annotation.dart';

part 'candidate_entity.freezed.dart';

@freezed
abstract class CandidateEntity with _$CandidateEntity {
  const factory CandidateEntity({
    required String id,
    required String name,
    required String profession,
    @Default('') String experienceYears,
    @Default('') String qualification,
    @Default('') String languages,
    @Default('') String gender,
    @Default(0) int age,
    @Default('') String currentCountry,
    @Default('') String targetCountries,
    @Default(false) bool isValidPassport,
    @Default(false) bool isVerified,
    @Default(false) bool isSaved,
    @Default(false) bool isContactRequested,
    @Default('') String contactRequestStatus,
    @Default('') String photoUrl,
    @Default('') String introVideoUrl,
    @Default('') String videoThumbnailUrl,
    @Default('') String cvUrl,
    @Default('') String expectedSalary,
    @Default('') String bio,

    // Fields from api/job-seekers list
    int? userId,
    int? profileId,
    @Default('') String verificationBadge,
    @Default('') String professionWithExperience,
    @Default('') String currentCountryFlag,
    @Default('') String passportStatusLabel,
    @Default(<String>[]) List<String> targetCountryNames,
    @Default('') String email,
    @Default('') String phone,
  }) = _CandidateEntity;
}
