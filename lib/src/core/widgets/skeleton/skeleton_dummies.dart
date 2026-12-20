import 'package:m_kemet/src/features/auth/domain/entities/country_entity.dart';
import 'package:m_kemet/src/features/company/data/models/company_contact_request_model.dart';
import 'package:m_kemet/src/features/company/domain/entities/candidate_entity.dart';
import 'package:m_kemet/src/features/job_seeker/domain/entities/company_listing_entity.dart';
import 'package:m_kemet/src/features/job_seeker/domain/entities/profession_entity.dart';

/// Network-free dummy fixtures for [Skeletonizer] loading states.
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

  static final CompanyListingEntity company = CompanyListingEntity(
    id: 0,
    companyName: 'Company Placeholder Name',
    industry: 'Healthcare & Medical Services',
    professionId: 1,
    profession: const ProfessionEntity(
      id: 1,
      name: 'General Practitioner',
      category: 'Healthcare',
    ),
    salary: '5000',
    age: '30',
    countryId: 1,
    country: const CountryEntity(
      id: 1,
      name: 'Saudi Arabia',
      code: 'SA',
    ),
    city: 'Riyadh',
    address: 'King Fahd Road, District Center',
    createdAt: DateTime(2026),
  );

  static List<CompanyListingEntity> companyList({int count = 4}) =>
      List<CompanyListingEntity>.filled(count, company);

  static const CompanyContactRequestModel contactRequest =
      CompanyContactRequestModel(
        id: 0,
        code: '#REQ-0000',
        name: 'Candidate Full Name',
        profession: 'Software Engineer',
        requestDate: '2026-01-01',
        status: 'pending',
        statusLabel: 'Pending Review',
      );

  static List<CompanyContactRequestModel> contactRequestList({int count = 4}) =>
      List<CompanyContactRequestModel>.filled(count, contactRequest);

  static const String profileName = 'Job Seeker Full Name';
  static const String profilePhone = '+20 100 000 0000';
  static const String profileEmail = 'user@example.com';
  static const String profileCountry = 'Egypt';
  static const String profileGender = 'Male';
  static const String profileProfession = 'Profession Title';
}
