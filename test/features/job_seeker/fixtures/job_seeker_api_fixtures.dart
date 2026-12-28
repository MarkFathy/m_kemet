/// Sanitized API fixtures shaped after `M-Kemet.postman_collection.json`.
/// Contains NO tokens, real emails, phone numbers, or personal data.
abstract final class JobSeekerApiFixtures {
  static const Map<String, dynamic> candidateProfileResponse = {
    'status': 'success',
    'data': {
      'profile': {
        'id': 33,
        'full_name': 'Sample Candidate',
        'email': 'sample@example.invalid',
        'phone': '0000000000',
        'birth_date': '1996-01-01',
        'gender': {'id': 1, 'name': 'Male'},
        'current_country': {'id': 2, 'name': 'Sample Country'},
        'qualification': {'id': 3, 'name': 'Bachelor'},
        'sub_specialization': 'Software Engineering',
        'experience_years': 3,
        'experience_level': {'id': 4, 'name': 'Mid'},
        'expected_salary': '8000',
        'willing_to_travel': 1,
        'languages': ['Arabic', 'English'],
        'skills': ['Flutter', 'Dart'],
        'summary': 'Sample professional summary.',
        'profession': {'id': 5, 'title': 'Mobile Developer'},
        'target_countries': [
          {'id': 10},
          11,
        ],
        'video': {'file_url': 'https://cdn.example.invalid/intro.mp4'},
        'completion_percentage': '85',
        'approval_status': 'approved',
        'can_apply': 'true',
        'documents': [
          {
            'id': 1,
            'document_type': 'cv',
            'file_url': 'https://cdn.example.invalid/cv.pdf',
            'is_approved': true,
          },
        ],
      },
    },
  };

  static const Map<String, dynamic> companyListingPayload = {
    'id': 12,
    'user_id': 99,
    'company_name': 'Sample Engineering Co',
    'industry': 'Construction',
    'profession': {
      'id': 4,
      'title': 'Civil Engineer',
      'category': 'Engineering',
    },
    'salary': '5000.00',
    'age': '30',
    'country': {'id': 2, 'name': 'Sample Country', 'code': 'XX', 'flag': '🏳️'},
    'city': 'Sample City',
    'address': '100 Example Street',
    'created_at': '2026-12-09T10:00:00Z',
    'has_applied': false,
  };

  static const Map<String, dynamic> paginatedCompaniesResponse = {
    'data': [companyListingPayload],
    'pagination': {
      'current_page': 1,
      'last_page': 2,
      'total': 20,
      'next_page_url': 'https://api.example.invalid/companies?page=2',
    },
  };

  static const Map<String, dynamic> contactRequestPayload = {
    'id': '21',
    'employer': {
      'id': 8,
      'company_name': 'Sample Corp',
      'logo_url': 'https://cdn.example.invalid/logo.png',
    },
    'notes': 'Sample interview message',
    'status': 'pending',
    'request_date': '2026-02-01T12:00:00Z',
    'initiated_by': 'company',
  };
}
