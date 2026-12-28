import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:flutter_test/flutter_test.dart';
import 'package:m_kemet/features/job_seeker/data/services/candidate_media_service.dart';
import 'package:m_kemet/features/job_seeker/domain/entities/companies/company_listing_entity.dart';
import 'package:m_kemet/features/job_seeker/domain/entities/contact_requests/contact_request_entity.dart';
import 'package:m_kemet/features/job_seeker/domain/entities/profile/candidate_document_entity.dart';
import 'package:m_kemet/features/job_seeker/domain/entities/profile/candidate_profile_detail_entity.dart';
import 'package:m_kemet/features/job_seeker/domain/entities/shared/job_seeker_failure.dart';
import 'package:m_kemet/features/job_seeker/presentation/shared/company_display_mapper.dart';
import 'package:m_kemet/features/job_seeker/presentation/shared/contact_request_display_mapper.dart';
import 'package:m_kemet/features/job_seeker/presentation/shared/job_seeker_l10n_mapper.dart';
import 'package:m_kemet/features/job_seeker/presentation/shared/profile_display_mapper.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:m_kemet/shared/domain/entities/country_entity.dart';
import 'package:m_kemet/shared/domain/entities/profession_entity.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  Future<BuildContext> pumpLocalizedContext(
    WidgetTester tester,
    Locale locale,
  ) async {
    late BuildContext captured;
    await tester.pumpWidget(
      MaterialApp(
        locale: locale,
        supportedLocales: S.delegate.supportedLocales,
        localizationsDelegates: const [
          S.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        home: Builder(
          builder: (context) {
            captured = context;
            return const SizedBox.shrink();
          },
        ),
      ),
    );
    await tester.pump();
    return captured;
  }

  testWidgets('maps JobSeekerFailure with placeholders and backend messages (EN & AR)', (
    tester,
  ) async {
    final en = await pumpLocalizedContext(tester, const Locale('en'));
    expect(
      const JobSeekerFailure.fileTooLarge(maxMb: 25).toLocalizedMessage(en),
      'File is larger than 25 MB',
    );
    expect(
      const JobSeekerFailure.videoTooLarge(maxMb: 100).toLocalizedMessage(en),
      'Video is larger than 100 MB',
    );
    expect(
      const JobSeekerFailure.server(
        statusCode: 422,
        backendMessage: 'Custom API message',
      ).toLocalizedMessage(en),
      'Custom API message',
    );
    expect(
      MediaPickError.videoTooLong.toLocalizedMessage(en),
      S.of(en).videoMaxDurationError,
    );
    expect(
      MediaPickError.cameraPermissionDenied.toLocalizedMessage(en),
      S.of(en).cameraPermissionDenied,
    );
    expect(
      MediaPickError.galleryPermissionDenied.toLocalizedMessage(en),
      S.of(en).galleryPermissionDenied,
    );
    expect(
      MediaPickError.passportScanFailed.toLocalizedMessage(en),
      S.of(en).passportScanError,
    );

    final ar = await pumpLocalizedContext(tester, const Locale('ar'));
    expect(
      const JobSeekerFailure.fileTooLarge(maxMb: 25).toLocalizedMessage(ar),
      'حجم الملف يتجاوز 25 ميجابايت',
    );
    expect(
      const JobSeekerFailure.videoTooLarge(maxMb: 100).toLocalizedMessage(ar),
      'حجم الفيديو يتجاوز 100 ميجابايت',
    );
  });

  test('display mappers format company, contact request, and avatar URL cleanly', () {
    final company = CompanyListingEntity(
      id: 1,
      companyName: 'Nile Co',
      industry: 'Construction',
      profession: const ProfessionEntity(
        id: 2,
        name: 'Engineer',
        category: 'Tech',
      ),
      salary: '5000.00',
      age: '30',
      country: const CountryEntity(id: 3, name: 'Egypt', flag: '🇪🇬'),
      city: 'Cairo',
      createdAt: DateTime(2026, 5, 9),
    );
    expect(company.subtitle, 'Construction');
    expect(company.isAgeNumeric, isTrue);
    expect(company.displayFormattedSalary, '5000');
    expect(company.displayCountry, '🇪🇬 Egypt');
    expect(company.displayLocationSummary, '🇪🇬 Egypt • Cairo');
    expect(company.displayCreatedDate, '2026-05-09');

    const request = ContactRequestEntity(
      id: 1,
      createdAt: '2026-12-28T10:30:00Z',
    );
    expect(request.formattedDate, '2026-12-28');

    const profile = CandidateProfileDetailEntity(
      documents: [
        CandidateDocumentEntity(
          id: 5,
          documentType: 'personal_photo',
          fileUrl: 'https://example.com/photo.jpg',
        ),
      ],
    );
    expect(profile.resolveAvatarUrl('https://example.com/auth.jpg'), 'https://example.com/auth.jpg');
    expect(profile.resolveAvatarUrl(null), 'https://example.com/photo.jpg');
  });
}
