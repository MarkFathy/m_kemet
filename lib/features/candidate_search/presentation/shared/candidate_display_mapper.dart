import 'package:m_kemet/generated/l10n.dart';
import 'package:m_kemet/shared/domain/entities/candidate_entity.dart';

extension CandidateCardDisplay on CandidateEntity {
  static final RegExp _numericExperiencePattern = RegExp(r'^\d+([.,]\d+)?$');

  String experienceText(S s) {
    final raw = experienceYears.trim();
    final isNumeric = _numericExperiencePattern.hasMatch(raw);
    return isNumeric ? '$raw ${s.yearsOld}' : raw;
  }

  String currentLocationLabel(S s) =>
      '${s.currentLocation}: ${currentCountryFlag.isNotEmpty ? '$currentCountryFlag ' : ''}$currentCountry';

  String verificationLabel(S s) =>
      verificationBadge.isNotEmpty ? verificationBadge : s.verifiedBadge;

  String passportLabel(S s) => passportStatusLabel.isNotEmpty
      ? passportStatusLabel
      : (isValidPassport ? s.validPassport : s.invalidPassport);
}

abstract final class CandidateFilterDisplay {
  static bool isAllSelection(String? value, S s) =>
      value == null ||
      value.isEmpty ||
      value == 'الكل' ||
      value == s.allOptions;

  static bool isMale(String? value) => value == 'ذكر' || value == 'male';

  static bool isFemale(String? value) => value == 'أنثى' || value == 'female';

  static String genderLabel(String gender, S s) {
    if (isMale(gender)) return s.male;
    if (isFemale(gender)) return s.female;
    return gender;
  }
}
