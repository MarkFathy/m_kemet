import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:m_kemet/features/candidate_search/domain/entities/lookups/candidate_search_lookups_entity.dart';
import 'package:m_kemet/features/candidate_search/domain/entities/search/candidate_search_filter_entity.dart';
import 'package:m_kemet/features/candidate_search/domain/entities/search/paginated_candidates_entity.dart';
import 'package:m_kemet/features/candidate_search/domain/entities/shared/candidate_search_failure.dart';
import 'package:m_kemet/features/candidate_search/domain/usecases/lookups/get_candidate_search_lookups_usecase.dart';
import 'package:m_kemet/features/candidate_search/domain/usecases/search/filter_candidates_usecase.dart';
import 'package:m_kemet/features/candidate_search/domain/usecases/search/get_initial_candidates_usecase.dart';
import 'package:m_kemet/features/candidate_search/domain/usecases/search/search_candidates_usecase.dart';
import 'package:m_kemet/features/candidate_search/presentation/search/bloc/candidate_search_bloc.dart';
import 'package:m_kemet/features/candidate_search/presentation/search/bloc/candidate_search_event.dart';
import 'package:m_kemet/features/candidate_search/presentation/search/bloc/candidate_search_state.dart';
import 'package:m_kemet/shared/domain/entities/candidate_entity.dart';
import 'package:m_kemet/shared/domain/entities/country_entity.dart';
import 'package:m_kemet/shared/domain/entities/profession_entity.dart';
import 'package:mocktail/mocktail.dart';

class _MockGetInitial extends Mock implements GetInitialCandidatesUseCase {}

class _MockSearch extends Mock implements SearchCandidatesUseCase {}

class _MockFilter extends Mock implements FilterCandidatesUseCase {}

class _MockGetLookups extends Mock implements GetCandidateSearchLookupsUseCase {}

void main() {
  late _MockGetInitial getInitial;
  late _MockSearch search;
  late _MockFilter filter;
  late _MockGetLookups getLookups;

  final candidates = [
    const CandidateEntity(id: '1', name: 'A', profession: 'Dev'),
    const CandidateEntity(id: '2', name: 'B', profession: 'QA'),
  ];

  CandidateSearchBloc build() => CandidateSearchBloc(
    getInitialCandidatesUseCase: getInitial,
    searchCandidatesUseCase: search,
    filterCandidatesUseCase: filter,
    getCandidateSearchLookupsUseCase: getLookups,
  );

  setUpAll(() {
    registerFallbackValue(const GetInitialCandidatesParams());
    registerFallbackValue(const SearchCandidatesParams(query: ''));
    registerFallbackValue(
      const FilterCandidatesParams(filter: CandidateSearchFilterEntity()),
    );
  });

  setUp(() {
    getInitial = _MockGetInitial();
    search = _MockSearch();
    filter = _MockFilter();
    getLookups = _MockGetLookups();

    when(() => getLookups.call()).thenAnswer(
      (_) async => const Right(
        CandidateSearchLookupsEntity(
          topCountries: [],
          popularProfessions: [],
        ),
      ),
    );
  });

  blocTest<CandidateSearchBloc, CandidateSearchState>(
    'fetch emits loading then success with candidates',
    build: () {
      when(() => getInitial.call(any())).thenAnswer(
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
      expect(bloc.state.failure, isNull);
    },
  );

  blocTest<CandidateSearchBloc, CandidateSearchState>(
    'fetch failure surfaces typed CandidateSearchFailure',
    build: () {
      when(() => getInitial.call(any())).thenAnswer(
        (_) async => const Left(
          CandidateSearchFailure.server(
            statusCode: 500,
            backendMessage: 'boom',
          ),
        ),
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
      expect(
        bloc.state.failure,
        const CandidateSearchFailure.server(
          statusCode: 500,
          backendMessage: 'boom',
        ),
      );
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
      verifyNever(() => getInitial.call(any()));
    },
  );

  blocTest<CandidateSearchBloc, CandidateSearchState>(
    'cancelled request never surfaces a failure state',
    build: () {
      when(() => getInitial.call(any())).thenAnswer(
        (_) async => const Left(CandidateSearchFailure.cancelled()),
      );
      return build();
    },
    act: (bloc) async {
      bloc.add(const CandidateSearchEvent.fetchRequested());
      await pumpEventQueue();
    },
    verify: (bloc) {
      expect(bloc.state.status, CandidateSearchStatus.loading);
      expect(bloc.state.failure, isNull);
    },
  );

  blocTest<CandidateSearchBloc, CandidateSearchState>(
    'load more appends the next page and drops duplicate candidates',
    build: () {
      when(
        () => getInitial.call(
          any(
            that: isA<GetInitialCandidatesParams>().having(
              (p) => p.page,
              'page',
              2,
            ),
          ),
        ),
      ).thenAnswer(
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

  blocTest<CandidateSearchBloc, CandidateSearchState>(
    'load more failure preserves candidates and records loadMoreFailure',
    build: () {
      when(() => getInitial.call(any())).thenAnswer(
        (_) async => const Left(CandidateSearchFailure.network()),
      );
      return build();
    },
    seed: () => CandidateSearchState(
      candidates: candidates,
      status: CandidateSearchStatus.success,
    ),
    act: (bloc) async {
      bloc.add(const CandidateSearchEvent.loadMoreRequested());
      await bloc.stream.firstWhere((s) => !s.isLoadingMore);
    },
    verify: (bloc) {
      expect(bloc.state.candidates, candidates);
      expect(bloc.state.loadMoreFailure, const CandidateSearchFailure.network());
      expect(bloc.state.status, CandidateSearchStatus.success);
    },
  );

  test('droppable ignores overlapping loadMoreRequested calls', () async {
    final gate = Completer<PaginatedCandidatesEntity>();
    var calls = 0;
    when(() => getInitial.call(any())).thenAnswer((_) async {
      calls++;
      return Right(await gate.future);
    });

    final bloc = build()
      ..emit(
        CandidateSearchState(
          candidates: candidates,
          status: CandidateSearchStatus.success,
        ),
      );
    addTearDown(bloc.close);

    bloc
      ..add(const CandidateSearchEvent.loadMoreRequested())
      ..add(const CandidateSearchEvent.loadMoreRequested());
    await Future<void>.delayed(Duration.zero);
    expect(calls, 1);

    gate.complete(
      const PaginatedCandidatesEntity(
        candidates: [CandidateEntity(id: '3', name: 'C', profession: 'PM')],
        currentPage: 2,
        hasMore: false,
      ),
    );
    await pumpEventQueue();
    expect(bloc.state.candidates.map((c) => c.id), ['1', '2', '3']);
  });

  test('refreshLookups invalidates cache and refreshes countries/professions', () async {
    when(() => getInitial.call(any())).thenAnswer(
      (_) async => const Right(
        PaginatedCandidatesEntity(
          candidates: [],
          currentPage: 1,
          hasMore: false,
        ),
      ),
    );
    when(() => getLookups.call()).thenAnswer(
      (_) async => const Right(
        CandidateSearchLookupsEntity(
          topCountries: [CountryEntity(id: 1, name: 'Egypt')],
          popularProfessions: [ProfessionEntity(id: 2, name: 'Engineer')],
        ),
      ),
    );

    final bloc = build()
      ..add(const CandidateSearchEvent.fetchRequested(refreshLookups: true));
    addTearDown(bloc.close);

    await pumpEventQueue();
    verify(() => getLookups.invalidateCache()).called(1);
    expect(bloc.state.topCountries.map((c) => c.name), ['Egypt']);
    expect(bloc.state.popularProfessions.map((p) => p.name), ['Engineer']);
  });

  test('superseded _loadLookups generation drops stale locale lookups', () async {
    final firstLookup = Completer<CandidateSearchLookupsEntity>();
    final secondLookup = Completer<CandidateSearchLookupsEntity>();
    var lookupCall = 0;

    when(() => getInitial.call(any())).thenAnswer(
      (_) async => const Right(
        PaginatedCandidatesEntity(
          candidates: [],
          currentPage: 1,
          hasMore: false,
        ),
      ),
    );
    when(() => getLookups.call()).thenAnswer((_) async {
      lookupCall++;
      return Right(
        await (lookupCall == 1 ? firstLookup.future : secondLookup.future),
      );
    });

    final bloc = build();
    addTearDown(bloc.close);

    bloc.add(const CandidateSearchEvent.fetchRequested(refreshLookups: true));
    await Future<void>.delayed(Duration.zero);
    bloc.add(const CandidateSearchEvent.fetchRequested(refreshLookups: true));
    await Future<void>.delayed(Duration.zero);

    secondLookup.complete(
      const CandidateSearchLookupsEntity(
        topCountries: [CountryEntity(id: 2, name: 'Saudi Arabia')],
        popularProfessions: [ProfessionEntity(id: 20, name: 'Architect')],
      ),
    );
    await pumpEventQueue();

    firstLookup.complete(
      const CandidateSearchLookupsEntity(
        topCountries: [CountryEntity(id: 1, name: 'Stale Country')],
        popularProfessions: [ProfessionEntity(id: 10, name: 'Stale Job')],
      ),
    );
    await pumpEventQueue();

    expect(bloc.state.topCountries.map((c) => c.name), ['Saudi Arabia']);
    expect(bloc.state.popularProfessions.map((p) => p.name), ['Architect']);
    expect(bloc.state.lookupsLoading, isFalse);
  });

  test('copyWith preserves untouched candidates', () {
    final state = CandidateSearchState(candidates: candidates);
    final next = state.copyWith(status: CandidateSearchStatus.loading);

    expect(state.candidates, equals(next.candidates));
    expect(state, equals(state.copyWith()));
    expect(state == next, isFalse);
  });

  test(
    'fetch facade completes without throwing and cancels RequestCancellation when closed',
    () async {
      GetInitialCandidatesParams? capturedParams;
      final gate = Completer<PaginatedCandidatesEntity>();
      when(() => getInitial.call(any())).thenAnswer((inv) async {
        capturedParams =
            inv.positionalArguments.first as GetInitialCandidatesParams;
        return Right(await gate.future);
      });

      final bloc = build();
      final pending = bloc.fetch();
      await Future<void>.delayed(Duration.zero);
      await bloc.close();

      expect(capturedParams?.cancellation?.isCancelled, isTrue);
      gate.complete(
        PaginatedCandidatesEntity(
          candidates: candidates,
          currentPage: 1,
          total: 5,
          hasMore: true,
        ),
      );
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
    act: (bloc) =>
        bloc.add(const CandidateSearchEvent.bookmarksSynced({'1', '3'})),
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
