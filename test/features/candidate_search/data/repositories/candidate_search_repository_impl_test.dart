import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:m_kemet/core/error/exceptions.dart';
import 'package:m_kemet/core/network/request_cancellation.dart';
import 'package:m_kemet/features/candidate_search/data/datasources/candidate_search_remote_data_source.dart';
import 'package:m_kemet/features/candidate_search/data/models/search/candidate_search_filter_model.dart';
import 'package:m_kemet/features/candidate_search/data/models/search/paginated_candidates_model.dart';
import 'package:m_kemet/features/candidate_search/data/repositories/candidate_search_repository_impl.dart';
import 'package:m_kemet/features/candidate_search/domain/entities/search/candidate_search_filter_entity.dart';
import 'package:m_kemet/features/candidate_search/domain/entities/shared/candidate_search_failure.dart';
import 'package:m_kemet/shared/domain/entities/candidate_entity.dart';
import 'package:m_kemet/shared/domain/entities/country_entity.dart';
import 'package:m_kemet/shared/domain/entities/profession_entity.dart';
import 'package:mocktail/mocktail.dart';

class _MockRemote extends Mock implements CandidateSearchRemoteDataSource {}

void main() {
  late _MockRemote remote;
  late String currentLang;
  late CandidateSearchRepositoryImpl repo;

  setUpAll(() {
    registerFallbackValue(const CandidateSearchFilterModel());
  });

  setUp(() {
    remote = _MockRemote();
    currentLang = 'ar';
    repo = CandidateSearchRepositoryImpl(
      remoteDataSource: remote,
      currentLanguage: () => currentLang,
    );
  });

  const paginatedModel = PaginatedCandidatesModel(
    candidates: [
      CandidateEntity(id: '1', name: 'Omar', profession: 'Engineer'),
    ],
    currentPage: 1,
    lastPage: 2,
    total: 15,
    hasMore: true,
  );

  void stubLookupsSuccess() {
    when(() => remote.getTopCountries())
        .thenAnswer((_) async => [const CountryEntity(id: 1, name: 'Egypt')]);
    when(() => remote.getPopularProfessions())
        .thenAnswer((_) async => [const ProfessionEntity(id: 2, name: 'Plumber')]);
  }

  group('CandidateSearchRepositoryImpl', () {
    test('getInitialCandidates maps PaginatedCandidatesModel to entity', () async {
      when(() => remote.getInitialCandidates())
          .thenAnswer((_) async => paginatedModel);

      final result = await repo.getInitialCandidates();

      expect(result.isRight(), isTrue);
      result.fold((_) => fail('Expected Right'), (entity) {
        expect(entity.candidates, hasLength(1));
        expect(entity.currentPage, 1);
        expect(entity.hasMore, isTrue);
      });
    });

    test('searchCandidates and filterCandidates delegate using CandidateSearchFilterModel', () async {
      when(() => remote.searchCandidates('eng'))
          .thenAnswer((_) async => paginatedModel);
      when(() => remote.filterCandidates(any(), page: 2))
          .thenAnswer((_) async => paginatedModel);

      final searchRes = await repo.searchCandidates('eng');
      final filterRes = await repo.filterCandidates(
        const CandidateSearchFilterEntity(professionId: 3),
        page: 2,
      );

      expect(searchRes.isRight(), isTrue);
      expect(filterRes.isRight(), isTrue);
      verify(
        () => remote.filterCandidates(
          const CandidateSearchFilterModel(professionId: 3),
          page: 2,
        ),
      ).called(1);
    });

    test('maps ServerException, Network, NotFound, Cancel, Format, and unexpected errors', () async {
      when(() => remote.getInitialCandidates())
          .thenThrow(const NotFoundException(404, 'Missing', null));
      (await repo.getInitialCandidates()).fold(
        (f) => expect(f, const CandidateSearchFailure.notFound()),
        (_) => fail('Expected Left'),
      );

      when(() => remote.getInitialCandidates())
          .thenThrow(const NetworkException(NetworkErrorKind.noInternet));
      (await repo.getInitialCandidates()).fold(
        (f) => expect(f, const CandidateSearchFailure.network()),
        (_) => fail('Expected Left'),
      );

      when(() => remote.getInitialCandidates())
          .thenThrow(const CancelledException());
      (await repo.getInitialCandidates()).fold(
        (f) => expect(f, const CandidateSearchFailure.cancelled()),
        (_) => fail('Expected Left'),
      );

      when(() => remote.getInitialCandidates())
          .thenThrow(const FormatException('bad json'));
      (await repo.getInitialCandidates()).fold(
        (f) => expect(f, const CandidateSearchFailure.invalidResponse()),
        (_) => fail('Expected Left'),
      );

      when(() => remote.getInitialCandidates())
          .thenThrow(const ServerException(500, 'Boom', null));
      (await repo.getInitialCandidates()).fold(
        (f) => expect(
          f,
          const CandidateSearchFailure.server(
            statusCode: 500,
            backendMessage: 'Boom',
          ),
        ),
        (_) => fail('Expected Left'),
      );

      when(() => remote.getInitialCandidates())
          .thenThrow(StateError('unexpected'));
      (await repo.getInitialCandidates()).fold(
        (f) => expect(f, const CandidateSearchFailure.server()),
        (_) => fail('Expected Left'),
      );
    });

    test('maps Dio timeout/connectionError to network and cancel to cancelled', () async {
      for (final type in const [
        DioExceptionType.connectionTimeout,
        DioExceptionType.receiveTimeout,
        DioExceptionType.sendTimeout,
        DioExceptionType.connectionError,
      ]) {
        when(() => remote.getInitialCandidates()).thenThrow(
          DioException(
            requestOptions: RequestOptions(path: '/test'),
            type: type,
          ),
        );
        (await repo.getInitialCandidates()).fold(
          (f) => expect(f, const CandidateSearchFailure.network()),
          (_) => fail('Expected Left for $type'),
        );
      }

      when(() => remote.getInitialCandidates()).thenThrow(
        DioException(
          requestOptions: RequestOptions(path: '/test'),
          type: DioExceptionType.cancel,
        ),
      );
      (await repo.getInitialCandidates()).fold(
        (f) => expect(f, const CandidateSearchFailure.cancelled()),
        (_) => fail('Expected Left'),
      );
    });

    test('pre-cancelled RequestCancellation skips remote call', () async {
      final cancellation = RequestCancellation()..cancel('user');
      final res = await repo.getInitialCandidates(cancellation: cancellation);
      res.fold(
        (f) => expect(f, const CandidateSearchFailure.cancelled()),
        (_) => fail('Expected Left'),
      );
      verifyZeroInteractions(remote);
    });

    test('getLookups caches by language and invalidates cleanly', () async {
      stubLookupsSuccess();

      final first = await repo.getLookups();
      expect(first.isRight(), isTrue);
      verify(() => remote.getTopCountries()).called(1);

      final second = await repo.getLookups();
      expect(second.isRight(), isTrue);
      verifyNever(() => remote.getTopCountries());

      currentLang = 'en';
      final third = await repo.getLookups();
      expect(third.isRight(), isTrue);
      verify(() => remote.getTopCountries()).called(1);

      repo.invalidateLookupsCache();
      final fourth = await repo.getLookups();
      expect(fourth.isRight(), isTrue);
      verify(() => remote.getTopCountries()).called(1);
    });

    test('getLookups fails fast on partial failure without caching', () async {
      stubLookupsSuccess();
      when(() => remote.getPopularProfessions())
          .thenThrow(const ServerException(500, 'Boom', null));

      final res = await repo.getLookups();
      expect(res.isLeft(), isTrue);
      res.fold(
        (f) => expect(
          f,
          const CandidateSearchFailure.server(
            statusCode: 500,
            backendMessage: 'Boom',
          ),
        ),
        (_) => fail('Expected Left'),
      );

      when(() => remote.getPopularProfessions()).thenAnswer(
        (_) async => [const ProfessionEntity(id: 2, name: 'Plumber')],
      );
      final retry = await repo.getLookups();
      expect(retry.isRight(), isTrue);
      verify(() => remote.getPopularProfessions()).called(2);
    });

    test('does not cache lookups when language switches mid-fetch', () async {
      final gate = Completer<List<ProfessionEntity>>();
      when(() => remote.getTopCountries())
          .thenAnswer((_) async => [const CountryEntity(id: 1, name: 'Egypt')]);
      when(() => remote.getPopularProfessions()).thenAnswer((_) => gate.future);

      final future = repo.getLookups();
      currentLang = 'en';
      gate.complete([const ProfessionEntity(id: 2, name: 'Plumber')]);
      await future;

      when(() => remote.getPopularProfessions()).thenAnswer(
        (_) async => [const ProfessionEntity(id: 2, name: 'Plumber EN')],
      );
      final next = await repo.getLookups();
      expect(next.isRight(), isTrue);
      verify(() => remote.getPopularProfessions()).called(2);
    });

    test('getTopCountries and getPopularProfessions return lists on success', () async {
      stubLookupsSuccess();

      final countries = await repo.getTopCountries();
      final professions = await repo.getPopularProfessions();

      expect(countries.getOrElse((_) => []), hasLength(1));
      expect(professions.getOrElse((_) => []), hasLength(1));
    });
  });
}
