import 'package:m_kemet/shared/domain/entities/candidate_entity.dart';

abstract final class CandidateModel {
  static CandidateEntity fromJson(Map<String, dynamic> json) {
    // Current country
    var countryName = '';
    var countryFlag = '';
    if (json['current_country'] is Map) {
      final cMap = json['current_country'] as Map;
      countryName = cMap['name']?.toString() ?? '';
      countryFlag = cMap['flag']?.toString() ?? '';
    } else if (json['country'] is Map) {
      final cMap = json['country'] as Map;
      countryName = cMap['name']?.toString() ?? '';
      countryFlag = cMap['flag']?.toString() ?? '';
    } else if (json['current_country_name'] != null) {
      countryName = json['current_country_name'].toString();
    } else if (json['country_name'] != null) {
      countryName = json['country_name'].toString();
    } else if (json['currentCountry'] != null) {
      countryName = json['currentCountry'].toString();
    }
    if (countryFlag.isEmpty && json['current_country_flag'] != null) {
      countryFlag = json['current_country_flag'].toString();
    }

    // Target countries
    var targetNames = <String>[];
    if (json['target_country_names'] is List) {
      targetNames = (json['target_country_names'] as List)
          .map((e) => e.toString())
          .toList();
    } else if (json['target_countries'] is List) {
      for (final item in json['target_countries'] as List<dynamic>) {
        if (item is Map && item['name'] != null) {
          targetNames.add(item['name'].toString());
        } else if (item is String) {
          targetNames.add(item);
        }
      }
    }
    final targetCountriesStr = targetNames.isNotEmpty
        ? targetNames.join(', ')
        : (json['targetCountries']?.toString() ?? '');

    // Passport status
    var hasPassport = false;
    var passportLabel = '';
    if (json['passport_status'] is Map) {
      final pMap = json['passport_status'] as Map;
      hasPassport = pMap['has_passport'] == true || pMap['is_approved'] == true;
      passportLabel = pMap['status_label']?.toString() ?? '';
    }
    if (passportLabel.isEmpty && json['passport_status_label'] != null) {
      passportLabel = json['passport_status_label'].toString();
    }
    if (json['isValidPassport'] is bool) {
      hasPassport = json['isValidPassport'] as bool;
    }

    // Experience
    final profWithExp = json['profession_with_experience']?.toString() ?? '';
    var expYearsStr = '';
    final experienceLevel = json['experience_level'];
    if (experienceLevel is Map<String, dynamic> &&
        experienceLevel['name'] != null) {
      expYearsStr = experienceLevel['name'].toString();
    } else if (experienceLevel is String && experienceLevel.isNotEmpty) {
      expYearsStr = experienceLevel;
    } else if (json['experience_level_name'] != null) {
      expYearsStr = json['experience_level_name'].toString();
    } else if (json['experience_years'] != null) {
      final expVal = json['experience_years'];
      if (expVal == 0 || expVal == '0') {
        if (profWithExp.contains('|')) {
          expYearsStr = profWithExp.split('|').last.trim();
        } else {
          expYearsStr = '';
        }
      } else {
        expYearsStr = expVal.toString();
      }
    } else if (json['experienceYears'] != null) {
      expYearsStr = json['experienceYears'].toString();
    }

    // Gender
    var genderStr = '';
    final gender = json['gender'];
    if (gender is Map<String, dynamic>) {
      genderStr = gender['name']?.toString() ?? '';
    } else if (gender != null) {
      genderStr = gender.toString();
    }

    // Languages
    var languagesStr = '';
    if (json['languages'] is List) {
      languagesStr = (json['languages'] as List).join(', ');
    } else if (json['languages'] != null) {
      languagesStr = json['languages'].toString();
    }

    // Qualification
    var qualificationStr = '';
    final qualification = json['qualification'];
    if (json['qualification_text'] != null) {
      qualificationStr = json['qualification_text'].toString();
    } else if (qualification is Map<String, dynamic>) {
      qualificationStr = qualification['name']?.toString() ?? '';
    } else if (qualification != null) {
      qualificationStr = qualification.toString();
    }

    // Video
    var videoUrl = '';
    var videoThumbnail = '';
    if (json['video'] is Map) {
      final vMap = json['video'] as Map;
      videoUrl = vMap['video_url']?.toString() ?? '';
      videoThumbnail = vMap['thumbnail_url']?.toString() ?? '';
    } else if (json['video_url'] != null) {
      videoUrl = json['video_url'].toString();
    } else if (json['introVideoUrl'] != null) {
      videoUrl = json['introVideoUrl'].toString();
    }
    if (videoThumbnail.isEmpty && json['video_thumbnail_url'] != null) {
      videoThumbnail = json['video_thumbnail_url'].toString();
    } else if (videoThumbnail.isEmpty && json['videoThumbnailUrl'] != null) {
      videoThumbnail = json['videoThumbnailUrl'].toString();
    }

    // Bio / Summary
    final bioStr = json['bio']?.toString() ?? json['summary']?.toString() ?? '';

    // Expected Salary
    final expectedSalaryStr =
        json['expected_salary']?.toString() ??
        json['expectedSalary']?.toString() ??
        '';

    // Contact request status
    var contactStatus = '';
    if (json['contact_request'] is Map) {
      final cr = json['contact_request'] as Map;
      contactStatus = cr['status']?.toString().toLowerCase() ?? '';
    } else if (json['application'] is Map) {
      final app = json['application'] as Map;
      contactStatus = app['status']?.toString().toLowerCase() ?? '';
    } else if (json['contact_request_status'] != null) {
      contactStatus = json['contact_request_status'].toString().toLowerCase();
    } else if (json['contact_status'] != null) {
      contactStatus = json['contact_status'].toString().toLowerCase();
    } else if (json['status'] != null) {
      contactStatus = json['status'].toString().toLowerCase();
    }

    final isRejected =
        contactStatus == 'rejected' ||
        contactStatus == 'refused' ||
        contactStatus == 'declined' ||
        contactStatus.contains('مرفوض');

    var hasContactReq = false;
    if (!isRejected) {
      hasContactReq =
          json['already_sent'] == true ||
          json['has_contact_request'] == true ||
          json['is_contact_requested'] == true ||
          (json['contact_request'] != null &&
              json['contact_request'] != false) ||
          (json['application'] != null && json['application'] != false);
    }

    return CandidateEntity(
      id: (json['id'] ?? json['user_id'])?.toString() ?? '',
      name: json['name']?.toString() ?? '',
      profession:
          json['profession_title']?.toString() ??
          json['profession']?.toString() ??
          '',
      experienceYears: expYearsStr,
      qualification: qualificationStr,
      languages: languagesStr,
      gender: genderStr,
      age: json['age'] is int
          ? json['age'] as int
          : int.tryParse(json['age']?.toString() ?? '0') ?? 0,
      currentCountry: countryName,
      targetCountries: targetCountriesStr,
      isValidPassport: hasPassport,
      isVerified: json['is_verified'] == true || json['isVerified'] == true,
      isSaved: json['is_bookmarked'] == true || json['isSaved'] == true,
      isContactRequested: hasContactReq,
      contactRequestStatus: contactStatus,
      photoUrl:
          json['profile_photo']?.toString() ??
          json['photoUrl']?.toString() ??
          '',
      introVideoUrl: videoUrl,
      videoThumbnailUrl: videoThumbnail,
      cvUrl: json['cvUrl']?.toString() ?? '',
      expectedSalary: expectedSalaryStr,
      bio: bioStr,
      userId: json['user_id'] is int
          ? json['user_id'] as int
          : int.tryParse(json['user_id']?.toString() ?? ''),
      profileId: json['profile_id'] is int
          ? json['profile_id'] as int
          : int.tryParse(json['profile_id']?.toString() ?? ''),
      verificationBadge: json['verification_badge']?.toString() ?? '',
      professionWithExperience:
          json['profession_with_experience']?.toString() ?? '',
      currentCountryFlag: countryFlag,
      passportStatusLabel: passportLabel,
      targetCountryNames: targetNames,
      email: json['email']?.toString() ?? '',
      phone: json['phone']?.toString() ?? '',
    );
  }
}

extension CandidateModelJson on CandidateEntity {
  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'profession': profession,
    'experienceYears': experienceYears,
    'qualification': qualification,
    'languages': languages,
    'gender': gender,
    'age': age,
    'currentCountry': currentCountry,
    'targetCountries': targetCountries,
    'isValidPassport': isValidPassport,
    'isVerified': isVerified,
    'isSaved': isSaved,
    'photoUrl': photoUrl,
    'introVideoUrl': introVideoUrl,
    'video_thumbnail_url': videoThumbnailUrl,
    'cvUrl': cvUrl,
    'expectedSalary': expectedSalary,
    'bio': bio,
    'user_id': userId,
    'profile_id': profileId,
    'verification_badge': verificationBadge,
    'profession_with_experience': professionWithExperience,
    'current_country_flag': currentCountryFlag,
    'passport_status_label': passportStatusLabel,
    'target_country_names': targetCountryNames,
    'is_contact_requested': isContactRequested,
    'contact_request_status': contactRequestStatus,
    'email': email,
    'phone': phone,
  };
}
