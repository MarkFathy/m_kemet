import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:m_kemet/core/error/exceptions.dart';
import 'package:m_kemet/core/services/media_compression_service.dart';
import 'package:m_kemet/features/auth/domain/entities/gender_entity.dart';
import 'package:m_kemet/features/job_seeker/data/datasources/job_seeker_remote_data_source.dart';
import 'package:m_kemet/features/job_seeker/data/models/candidate_profile_update_request.dart';
import 'package:m_kemet/features/job_seeker/data/models/contact_request_model.dart';
import 'package:m_kemet/features/job_seeker/data/repositories/job_seeker_repository_impl.dart';
import 'package:m_kemet/features/job_seeker/domain/entities/candidate_document_entity.dart';
import 'package:m_kemet/features/job_seeker/domain/entities/candidate_profile_detail_entity.dart';
import 'package:m_kemet/features/job_seeker/domain/entities/company_listing_entity.dart';
import 'package:m_kemet/features/job_seeker/domain/entities/experience_level_entity.dart';
import 'package:m_kemet/features/job_seeker/domain/entities/paginated_companies_entity.dart';
import 'package:m_kemet/features/job_seeker/domain/entities/qualification_entity.dart';
import 'package:m_kemet/shared/domain/entities/country_entity.dart';
import 'package:m_kemet/shared/domain/entities/profession_entity.dart';
import 'package:mocktail/mocktail.dart';

class _MockRemote extends Mock implements JobSeekerRemoteDataSource {}

class _MockCompressor extends Mock implements MediaCompressionService {}

void main() {
  late _MockRemote remote;
  late _MockCompressor compressor;
  late JobSeekerRepositoryImpl repo;

  setUpAll(() {
    registerFallbackValue(const CandidateProfileUpdateRequest());
    registerFallbackValue(File('dummy'));
  });

  setUp(() {
    remote = _MockRemote();
    compressor = _MockCompressor();
    repo = JobSeekerRepositoryImpl(
      remoteDataSource: remote,
      mediaCompressionService: compressor,
    );
  });

  group('JobSeekerRepositoryImpl', () {
    test('lookup methods return remote data on success', () async {
      when(() => remote.fetchProfessions())
          .thenAnswer((_) async => [const ProfessionEntity(id: 1, name: 'Dev')]);
      when(() => remote.fetchExperienceLevels())
          .thenAnswer((_) async => [const ExperienceLevelEntity(id: 1, name: 'Mid')]);
      when(() => remote.fetchQualifications())
          .thenAnswer((_) async => [const QualificationEntity(id: 1, name: 'BSc')]);
      when(() => remote.fetchCountries())
          .thenAnswer((_) async => [const CountryEntity(id: 1, name: 'Egypt')]);
      when(() => remote.fetchGenders())
          .thenAnswer((_) async => [const GenderEntity(id: 1, name: 'Male')]);

      expect((await repo.getProfessions()).isRight(), isTrue);
      expect((await repo.getExperienceLevels()).isRight(), isTrue);
      expect((await repo.getQualifications()).isRight(), isTrue);
      expect((await repo.getCountries()).isRight(), isTrue);
      expect((await repo.getGenders()).isRight(), isTrue);
    });

    test('getCandidateProfile and updateCandidateProfile handle success and failure', () async {
      const profile = CandidateProfileDetailEntity(id: 1, name: 'Tariq');
      when(() => remote.fetchCandidateProfile()).thenAnswer((_) async => profile);
      when(() => remote.updateCandidateProfile(any()))
          .thenThrow(const ServerException(422, 'Invalid', null));

      expect((await repo.getCandidateProfile()).isRight(), isTrue);
      expect(
        (await repo.updateCandidateProfile(const CandidateProfileUpdateRequest()))
            .isLeft(),
        isTrue,
      );
    });

    test('uploadDocument compresses small file, uploads, and returns Right', () async {
      final tempDir = await Directory.systemTemp.createTemp('repo_upload_');
      try {
        final file = File('${tempDir.path}/id.jpg')..writeAsBytesSync([1, 2, 3]);
        const doc = CandidateDocumentEntity(id: 1, documentType: 'passport');

        when(() => compressor.compressImageForUpload(file))
            .thenAnswer((_) async => file);
        when(
          () => remote.uploadDocument(
            documentType: 'passport',
            file: file,
            onSendProgress: any(named: 'onSendProgress'),
          ),
        ).thenAnswer((_) async => doc);

        final res = await repo.uploadDocument(documentType: 'passport', file: file);
        expect(res.isRight(), isTrue);
      } finally {
        await tempDir.delete(recursive: true);
      }
    });

    test('companies and contact requests delegate to remoteDataSource', () async {
      const company = CompanyListingEntity(id: 10, companyName: 'Kemet Co');
      when(() => remote.fetchCompanies(page: 1, perPage: 10)).thenAnswer(
        (_) async => const PaginatedCompaniesEntity(
          companies: [company],
          currentPage: 1,
          hasMore: false,
          lastPage: 1,
          total: 1,
        ),
      );
      when(() => remote.fetchCompanyDetail(10))
          .thenAnswer((_) async => company);
      when(() => remote.applyToCompany(10, notes: 'Hi'))
          .thenAnswer((_) async {});
      when(() => remote.fetchMyContactRequests())
          .thenAnswer((_) async => [const ContactRequestModel(id: 1)]);

      expect((await repo.getCompanies()).isRight(), isTrue);
      expect((await repo.getCompanyDetail(10)).isRight(), isTrue);
      expect((await repo.applyToCompany(10, notes: 'Hi')).isRight(), isTrue);
      expect((await repo.getMyContactRequests()).isRight(), isTrue);
    });
  });
}
