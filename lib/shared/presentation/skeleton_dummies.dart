import 'package:m_kemet/shared/domain/entities/candidate_entity.dart';

/// Network-free dummy fixtures for loading skeletons.
abstract final class SkeletonDummies {
  static const CandidateEntity candidate = CandidateEntity(
    id: 'skeleton_candidate',
    name: 'Candidate Full Name',
    profession: 'Software Engineer',
    experienceYears: '5 years',
    gender: 'male',
    age: 29,
    currentCountry: 'Egypt',
    targetCountries: 'Saudi Arabia, UAE',
    isValidPassport: true,
    passportStatusLabel: 'Valid Passport',
    isVerified: true,
    verificationBadge: 'Verified',
    expectedSalary: '5000 - 8000',
    bio:
        'Experienced professional with strong background in software development and mobile engineering.',
  );

  static List<CandidateEntity> candidateList({int count = 4}) =>
      List<CandidateEntity>.filled(count, candidate);
}
