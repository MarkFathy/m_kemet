import 'package:bloc_test/bloc_test.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:m_kemet/src/core/error/exceptions.dart';
import 'package:m_kemet/src/core/error/failure.dart';
import 'package:m_kemet/src/core/usecases/usecase.dart';
import 'package:m_kemet/src/features/candidate_search/domain/entities/candidate_search_filter_entity.dart';
import 'package:m_kemet/src/features/candidate_search/domain/entities/paginated_candidates_entity.dart';
import 'package:m_kemet/src/features/candidate_search/domain/usecases/filter_candidates_usecase.dart';
import 'package:m_kemet/src/features/candidate_search/domain/usecases/get_initial_candidates_usecase.dart';
import 'package:m_kemet/src/features/candidate_search/domain/usecases/get_popular_professions_usecase.dart';
import 'package:m_kemet/src/features/candidate_search/domain/usecases/get_top_countries_usecase.dart';
import 'package:m_kemet/src/features/candidate_search/domain/usecases/search_candidates_usecase.dart';
import 'package:m_kemet/src/features/candidate_search/presentation/bloc/candidate_search_bloc.dart';
import 'package:m_kemet/src/features/candidate_search/presentation/bloc/candidate_search_event.dart';
import 'package:m_kemet/src/features/candidate_search/presentation/bloc/candidate_search_state.dart';
import 'package:m_kemet/src/features/company/domain/entities/candidate_entity.dart';
import 'package:mocktail/mocktail.dart';

class _MockGetInitial extends Mock implements GetInitialCandidatesUseCase {}

class _MockSearch extends Mock implements SearchCandidatesUseCase {}

class _MockFilter extends Mock implements FilterCandidatesUseCase {}

class _MockTopCountries extends Mock implements GetTopCountriesUseCase {}

class _MockPopularProfessions extends Mock
    implements GetPopularProfessionsUseCase {}

void main() {
  late _MockGetInitial getInitial;
  late _MockSearch search;
  late _MockFilter filter;
  late _MockTopCountries topCountries;
  late _MockPopularProfessions popularProfessions;

  final candidates = [
    const CandidateEntity(id: '1', name: 'A', profession: 'Dev'),
    const CandidateEntity(id: '2', name: 'B', profession: 'QA'),
  ];

  CandidateSearchBloc build() => CandidateSearchBloc(
    getInitialCandidatesUseCase: getInitial,
    searchCandidatesUseCase: search,
    filterCandidatesUseCase: filter,
    getTopCountriesUseCase: topCountries,
    getPopularProfessionsUseCase: popularProfessions,
  );

  setUpAll(() {
    registerFallbackValue(const NoParams());
    registerFallbackValue(CancelToken());
    registerFallbackValue(const SearchCandidatesParams(query: ''));
    registerFallbackValue(
      const FilterCandidatesParams(filter: CandidateSearchFilterEntity()),
    );
  });

  setUp(() {
    getInitial = _MockGetInitial();
    search = _MockSearch();
    filter = _MockFilter();
    topCountries = _MockTopCountries();
    popularProfessions = _MockPopularProfessions();

    when(() => topCountries.call(any()))
        .thenAnswer((_) async => const Right([]));
    when(() => popularProfessions.call(any()))
        .thenAnswer((_) async => const Right([]));
  });

  blocTest<CandidateSearchBloc, CandidateSearchState>(
    'fetch emits loading then success with candidates',
    build: () {
      when(() => getInitial.call(1, cancelToken: any(named: 'cancelToken')))
          .thenAnswer(
            (_) async => Right(
              PaginatedCandidatesEntity(
                candidates: candidates,
                currentPage: 1,
                total: 5,
                hasMore: true,
              ),
            ),
          );
      return build();
    },
    act: (bloc) async {
      bloc.add(const CandidateSearchEvent.fetchRequested());
      await bloc.stream.firstWhere(
        (s) => s.status == CandidateSearchStatus.success,
      );
    },
    verify: (bloc) {
      expect(bloc.state.candidates.length, 2);
      expect(bloc.state.candidates.first.id, '1');
      expect(bloc.state.totalCandidates, 5);
      expect(bloc.state.hasMore, isTrue);
      expect(bloc.state.isLoadingMore, isFalse);
    },
  );

  blocTest<CandidateSearchBloc, CandidateSearchState>(
    'fetch failure surfaces a failure status',
    build: () {
      when(() => getInitial.call(1, cancelToken: any(named: 'cancelToken')))
          .thenAnswer(
            (_) async =>
                const Left(ServerFailure(ServerException(500, 'boom', null))),
          );
      return build();
    },
    act: (bloc) async {
      bloc.add(const CandidateSearchEvent.fetchRequested());
      await bloc.stream.firstWhere(
        (s) => s.status == CandidateSearchStatus.failure,
      );
    },
    verify: (bloc) {
      expect(bloc.state.errorMessage, 'boom');
    },
  );

  blocTest<CandidateSearchBloc, CandidateSearchState>(
    'bookmark toggle flips isSaved locally without a refetch',
    build: build,
    seed: () => CandidateSearchState(candidates: candidates),
    act: (bloc) => bloc.add(const CandidateSearchEvent.bookmarkToggled('1')),
    verify: (bloc) {
      expect(bloc.state.candidates.first.isSaved, isTrue);
      expect(bloc.state.candidates[1].isSaved, isFalse);
      verifyNever(
        () => getInitial.call(any(), cancelToken: any(named: 'cancelToken')),
      );
    },
  );

  blocTest<CandidateSearchBloc, CandidateSearchState>(
    'cancelled request never surfaces a failure state',
    build: () {
      when(() => getInitial.call(1, cancelToken: any(named: 'cancelToken')))
          .thenAnswer(
            (_) async => const Left(ServerFailure(CancelledException())),
          );
      return build();
    },
    act: (bloc) async {
      bloc.add(const CandidateSearchEvent.fetchRequested());
      await pumpEventQueue();
    },
    verify: (bloc) {
      expect(bloc.state.status, CandidateSearchStatus.loading);
      expect(bloc.state.errorMessage, isNull);
    },
  );

  blocTest<CandidateSearchBloc, CandidateSearchState>(
    'load more appends the next page and drops duplicate candidates',
    build: () {
      when(() => getInitial.call(2, cancelToken: any(named: 'cancelToken')))
          .thenAnswer(
            (_) async => Right(
              PaginatedCandidatesEntity(
                candidates: [
                  candidates[1],
                  const CandidateEntity(id: '3', name: 'C', profession: 'PM'),
                ],
                currentPage: 2,
                total: 3,
                hasMore: false,
              ),
            ),
          );
      return build();
    },
    seed: () => CandidateSearchState(
      candidates: candidates,
      totalCandidates: 3,
      status: CandidateSearchStatus.success,
    ),
    act: (bloc) async {
      bloc.add(const CandidateSearchEvent.loadMoreRequested());
      await bloc.stream.firstWhere((s) => !s.isLoadingMore);
    },
    verify: (bloc) {
      expect(bloc.state.candidates.map((c) => c.id).toList(), ['1', '2', '3']);
      expect(bloc.state.currentPage, 2);
      expect(bloc.state.hasMore, isFalse);
      expect(bloc.state.isLoadingMore, isFalse);
    },
  );

  test('copyWith preserves untouched candidates', () {
    final state = CandidateSearchState(candidates: candidates);
    final next = state.copyWith(status: CandidateSearchStatus.loading);

    expect(state.candidates, equals(next.candidates));
    expect(state, equals(state.copyWith()));
    expect(state == next, isFalse);
  });

  test(
    'fetch facade completes without throwing when the bloc closes',
    () async {
      when(() => getInitial.call(1, cancelToken: any(named: 'cancelToken')))
          .thenAnswer(
            (_) async => Right(
              PaginatedCandidatesEntity(
                candidates: candidates,
                currentPage: 1,
                total: 5,
                hasMore: true,
              ),
            ),
          );

      final bloc = build();
      final pending = bloc.fetch();
      await bloc.close();

      await expectLater(pending, completes);
    },
  );

  blocTest<CandidateSearchBloc, CandidateSearchState>(
    'bookmarksSynced updates all mismatched candidates in a single emission',
    build: build,
    seed: () => const CandidateSearchState(
      status: CandidateSearchStatus.success,
      candidates: [
        CandidateEntity(id: '1', name: 'A', profession: 'Dev'),
        CandidateEntity(id: '2', name: 'B', profession: 'QA', isSaved: true),
        CandidateEntity(id: '3', name: 'C', profession: 'PM'),
      ],
    ),
    act: (bloc) => bloc.add(const CandidateSearchEvent.bookmarksSynced({'1', '3'})),
    expect: () => [
      const CandidateSearchState(
        status: CandidateSearchStatus.success,
        candidates: [
          CandidateEntity(id: '1', name: 'A', profession: 'Dev', isSaved: true),
          CandidateEntity(id: '2', name: 'B', profession: 'QA'),
          CandidateEntity(id: '3', name: 'C', profession: 'PM', isSaved: true),
        ],
      ),
    ],
  );

  blocTest<CandidateSearchBloc, CandidateSearchState>(
    'bookmarksSynced emits nothing when saved states already match',
    build: build,
    seed: () => const CandidateSearchState(
      status: CandidateSearchStatus.success,
      candidates: [
        CandidateEntity(id: '1', name: 'A', profession: 'Dev', isSaved: true),
        CandidateEntity(id: '2', name: 'B', profession: 'QA'),
      ],
    ),
    act: (bloc) => bloc.add(const CandidateSearchEvent.bookmarksSynced({'1'})),
    expect: () => <CandidateSearchState>[],
  );
}
