import 'package:flutter_test/flutter_test.dart';
import 'package:m_kemet/core/error/exceptions.dart';
import 'package:m_kemet/core/error/failure.dart';
import 'package:m_kemet/features/candidate_search/data/datasources/candidate_search_remote_data_source.dart';
import 'package:m_kemet/features/candidate_search/data/repositories/candidate_search_repository_impl.dart';
import 'package:m_kemet/features/candidate_search/domain/entities/candidate_search_filter_entity.dart';
import 'package:m_kemet/shared/domain/entities/candidate_entity.dart';
import 'package:m_kemet/shared/domain/entities/country_entity.dart';
import 'package:m_kemet/shared/domain/entities/profession_entity.dart';
import 'package:mocktail/mocktail.dart';

class _MockRemote extends Mock implements CandidateSearchRemoteDataSource {}

void main() {
  late _MockRemote remote;
  late CandidateSearchRepositoryImpl repo;

  setUpAll(() {
    registerFallbackValue(const CandidateSearchFilterEntity());
  });

  setUp(() {
    remote = _MockRemote();
    repo = CandidateSearchRepositoryImpl(remoteDataSource: remote);
  });

  const paginatedResult = PaginatedCandidatesModelResult(
    candidates: [
      CandidateEntity(id: '1', name: 'Omar', profession: 'Engineer'),
    ],
    currentPage: 1,
    lastPage: 2,
    total: 15,
    hasMore: true,
  );

  group('CandidateSearchRepositoryImpl', () {
    test('getInitialCandidates maps PaginatedCandidatesModelResult to entity', () async {
      when(() => remote.getInitialCandidates(page: 1))
          .thenAnswer((_) async => paginatedResult);

      final result = await repo.getInitialCandidates(page: 1);

      expect(result.isRight(), isTrue);
      result.fold((_) => fail('Expected Right'), (entity) {
        expect(entity.candidates, hasLength(1));
        expect(entity.currentPage, 1);
        expect(entity.hasMore, isTrue);
      });
    });

    test('searchCandidates and filterCandidates delegate and handle ServerException', () async {
      when(() => remote.searchCandidates('eng', page: 1))
          .thenAnswer((_) async => paginatedResult);
      when(() => remote.filterCandidates(any(), page: 2))
          .thenThrow(const ServerException(500, 'Error', null));

      final searchRes = await repo.searchCandidates('eng');
      final filterRes = await repo.filterCandidates(
        const CandidateSearchFilterEntity(professionId: 3),
        page: 2,
      );

      expect(searchRes.isRight(), isTrue);
      expect(filterRes.isLeft(), isTrue);
      filterRes.fold(
        (f) => expect(f, isA<ServerFailure>()),
        (_) => fail('Expected Left'),
      );
    });

    test('getTopCountries and getPopularProfessions return lists on success', () async {
      when(() => remote.getTopCountries())
          .thenAnswer((_) async => [const CountryEntity(id: 1, name: 'Egypt')]);
      when(() => remote.getPopularProfessions()).thenAnswer(
        (_) async => [const ProfessionEntity(id: 2, name: 'Plumber')],
      );

      final countries = await repo.getTopCountries();
      final professions = await repo.getPopularProfessions();

      expect(countries.getOrElse((_) => []), hasLength(1));
      expect(professions.getOrElse((_) => []), hasLength(1));
    });
  });
}
