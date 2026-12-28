import 'package:m_kemet/features/job_seeker/domain/entities/companies/company_listing_entity.dart';
import 'package:m_kemet/shared/domain/entities/country_entity.dart';
import 'package:m_kemet/shared/domain/entities/profession_entity.dart';

/// Network-free dummy fixtures for job-seeker loading skeletons.
abstract final class JobSeekerSkeletonDummies {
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

  static const String profileName = 'Job Seeker Full Name';
  static const String profilePhone = '+20 100 000 0000';
  static const String profileEmail = 'user@example.com';
  static const String profileCountry = 'Egypt';
  static const String profileGender = 'Male';
  static const String profileProfession = 'Profession Title';
}
