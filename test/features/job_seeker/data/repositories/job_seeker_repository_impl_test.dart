import 'dart:async';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:m_kemet/core/error/exceptions.dart';
import 'package:m_kemet/core/network/request_cancellation.dart';
import 'package:m_kemet/features/job_seeker/data/datasources/job_seeker_remote_data_source.dart';
import 'package:m_kemet/features/job_seeker/data/models/companies/company_listing_model.dart';
import 'package:m_kemet/features/job_seeker/data/models/companies/paginated_companies_model.dart';
import 'package:m_kemet/features/job_seeker/data/models/contact_requests/contact_request_model.dart';
import 'package:m_kemet/features/job_seeker/data/models/lookups/experience_level_model.dart';
import 'package:m_kemet/features/job_seeker/data/models/lookups/qualification_model.dart';
import 'package:m_kemet/features/job_seeker/data/models/profile/candidate_document_model.dart';
import 'package:m_kemet/features/job_seeker/data/models/profile/candidate_profile_detail_model.dart';
import 'package:m_kemet/features/job_seeker/data/models/profile/candidate_profile_update_request_model.dart';
import 'package:m_kemet/features/job_seeker/data/repositories/job_seeker_repository_impl.dart';
import 'package:m_kemet/features/job_seeker/data/services/media_compression_service.dart';
import 'package:m_kemet/features/job_seeker/domain/entities/profile/update_candidate_profile_params.dart';
import 'package:m_kemet/features/job_seeker/domain/entities/shared/job_seeker_failure.dart';
import 'package:m_kemet/shared/domain/entities/country_entity.dart';
import 'package:m_kemet/shared/domain/entities/profession_entity.dart';
import 'package:mocktail/mocktail.dart';

class _MockRemote extends Mock implements JobSeekerRemoteDataSource {}

class _MockCompressor extends Mock implements MediaCompressionService {}

void main() {
  late _MockRemote remote;
  late _MockCompressor compressor;
  late String currentLang;
  late JobSeekerRepositoryImpl repo;

  setUpAll(() {
    registerFallbackValue(const CandidateProfileUpdateRequestModel());
    registerFallbackValue(File('dummy'));
  });

  setUp(() {
    remote = _MockRemote();
    compressor = _MockCompressor();
    currentLang = 'ar';
    repo = JobSeekerRepositoryImpl(
      remoteDataSource: remote,
      mediaCompressionService: compressor,
      currentLanguage: () => currentLang,
    );
  });

  void stubLookupsSuccess() {
    when(() => remote.fetchProfessions())
        .thenAnswer((_) async => [const ProfessionEntity(id: 1, name: 'Dev')]);
    when(() => remote.fetchExperienceLevels())
        .thenAnswer((_) async => [const ExperienceLevelModel(id: 1, name: 'Mid')]);
    when(() => remote.fetchQualifications())
        .thenAnswer((_) async => [const QualificationModel(id: 1, name: 'BSc')]);
    when(() => remote.fetchCountries())
        .thenAnswer((_) async => [const CountryEntity(id: 1, name: 'Egypt')]);
  }

  group('JobSeekerRepositoryImpl lookups & caching', () {
    test('getLookups caches by language and invalidates cleanly', () async {
      stubLookupsSuccess();

      final first = await repo.getLookups();
      expect(first.isRight(), isTrue);
      verify(() => remote.fetchProfessions()).called(1);

      final second = await repo.getLookups();
      expect(second.isRight(), isTrue);
      verifyNever(() => remote.fetchProfessions());

      currentLang = 'en';
      final third = await repo.getLookups();
      expect(third.isRight(), isTrue);
      verify(() => remote.fetchProfessions()).called(1);
    });

    test('getLookups fails fast on partial failure without caching', () async {
      stubLookupsSuccess();
      when(() => remote.fetchQualifications())
          .thenThrow(const ServerException(500, 'Boom', null));

      final res = await repo.getLookups();
      expect(res.isLeft(), isTrue);
      res.fold(
        (failure) => expect(
          failure,
          const JobSeekerFailure.server(statusCode: 500, backendMessage: 'Boom'),
        ),
        (_) => fail('expected Left'),
      );

      when(() => remote.fetchQualifications())
          .thenAnswer((_) async => [const QualificationModel(id: 1, name: 'BSc')]);
      final retry = await repo.getLookups();
      expect(retry.isRight(), isTrue);
    });

    test('does not cache lookups when language switches mid-fetch', () async {
      final gate = Completer<List<QualificationModel>>();
      when(() => remote.fetchProfessions())
          .thenAnswer((_) async => [const ProfessionEntity(id: 1, name: 'Dev')]);
      when(() => remote.fetchExperienceLevels())
          .thenAnswer((_) async => [const ExperienceLevelModel(id: 1, name: 'Mid')]);
      when(() => remote.fetchQualifications()).thenAnswer((_) => gate.future);
      when(() => remote.fetchCountries())
          .thenAnswer((_) async => [const CountryEntity(id: 1, name: 'Egypt')]);

      final future = repo.getLookups();
      currentLang = 'en';
      gate.complete([const QualificationModel(id: 1, name: 'BSc')]);
      await future;

      when(() => remote.fetchQualifications())
          .thenAnswer((_) async => [const QualificationModel(id: 1, name: 'BSc EN')]);
      final next = await repo.getLookups();
      expect(next.isRight(), isTrue);
      verify(() => remote.fetchQualifications()).called(2);
    });
  });

  group('JobSeekerRepositoryImpl mapping & exception handling', () {
    test('maps ServerException, Conflict, NotFound, and Network exceptions', () async {
      when(() => remote.fetchCandidateProfile())
          .thenThrow(const NotFoundException(404, 'Missing', null));
      final notFound = await repo.getCandidateProfile();
      notFound.fold(
        (f) => expect(f, const JobSeekerFailure.notFound()),
        (_) => fail('expected Left'),
      );

      when(() => remote.updateCandidateProfile(any()))
          .thenThrow(const ConflictException(409, 'Already exists', null));
      final conflict = await repo.updateCandidateProfile(
        const UpdateCandidateProfileParams(),
      );
      conflict.fold(
        (f) => expect(
          f,
          const JobSeekerFailure.conflict(backendMessage: 'Already exists'),
        ),
        (_) => fail('expected Left'),
      );

      when(() => remote.fetchMyContactRequests())
          .thenThrow(const NetworkException(NetworkErrorKind.noInternet));
      final net = await repo.getMyContactRequests();
      net.fold(
        (f) => expect(f, const JobSeekerFailure.network()),
        (_) => fail('expected Left'),
      );
    });

    test('maps Dio connection/receive/send timeouts to JobSeekerFailure.network()', () async {
      for (final type in const [
        DioExceptionType.connectionTimeout,
        DioExceptionType.receiveTimeout,
        DioExceptionType.sendTimeout,
        DioExceptionType.connectionError,
      ]) {
        when(() => remote.fetchMyContactRequests()).thenThrow(
          DioException(
            requestOptions: RequestOptions(path: '/test'),
            type: type,
          ),
        );
        final res = await repo.getMyContactRequests();
        res.fold(
          (f) => expect(f, const JobSeekerFailure.network()),
          (_) => fail('expected Left for $type'),
        );
      }
    });

    test('uploadDocument compresses file, uploads, maps toEntity, and deletes temp file', () async {
      final tempDir = await Directory.systemTemp.createTemp('repo_upload_');
      try {
        final original = File('${tempDir.path}/id.jpg')..writeAsBytesSync([1, 2, 3]);
        final compressed = File('${tempDir.path}/id_c.jpg')..writeAsBytesSync([1, 2]);
        const doc = CandidateDocumentModel(id: 1, documentType: 'passport');

        when(() => compressor.compressImageForUpload(any()))
            .thenAnswer((_) async => compressed);
        when(
          () => remote.uploadDocument(
            documentType: 'passport',
            file: compressed,
            onProgress: any(named: 'onProgress'),
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenAnswer((_) async => doc);

        final res = await repo.uploadDocument(
          documentType: 'passport',
          filePath: original.path,
        );
        expect(res.isRight(), isTrue);
        expect(compressed.existsSync(), isFalse);
        expect(original.existsSync(), isTrue);
      } finally {
        await tempDir.delete(recursive: true);
      }
    });

    test('pre-cancelled RequestCancellation skips remote call', () async {
      final cancellation = RequestCancellation()..cancel('user');
      final res = await repo.getCandidateProfile(cancellation: cancellation);
      res.fold(
        (f) => expect(f, const JobSeekerFailure.cancelled()),
        (_) => fail('expected Left'),
      );
      verifyZeroInteractions(remote);
    });

    test('companies and contact requests map Models to Entities', () async {
      const company = CompanyListingModel(id: 10, companyName: 'Sample Co');
      when(() => remote.fetchCompanies()).thenAnswer(
        (_) async => const PaginatedCompaniesModel(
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
      when(() => remote.fetchCandidateProfile())
          .thenAnswer((_) async => const CandidateProfileDetailModel(id: 5));

      expect((await repo.getCompanies()).isRight(), isTrue);
      expect((await repo.getCompanyDetail(10)).isRight(), isTrue);
      expect((await repo.applyToCompany(10, notes: 'Hi')).isRight(), isTrue);
      expect((await repo.getMyContactRequests()).isRight(), isTrue);
      expect((await repo.getCandidateProfile()).isRight(), isTrue);
    });
  });
}
