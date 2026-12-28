import 'package:flutter_test/flutter_test.dart';
import 'package:m_kemet/core/network/request_cancellation.dart';
import 'package:m_kemet/features/candidate_search/domain/entities/lookups/candidate_search_lookups_entity.dart';
import 'package:m_kemet/features/candidate_search/domain/entities/shared/candidate_search_failure.dart';
import 'package:m_kemet/shared/domain/entities/country_entity.dart';
import 'package:m_kemet/shared/domain/entities/profession_entity.dart';

void main() {
  group('RequestCancellation', () {
    test('notifies listeners once on cancel and immediately if already cancelled', () {
      final cancellation = RequestCancellation();
      var calls = 0;
      void listener() => calls++;

      cancellation
        ..addListener(listener)
        ..cancel('superseded')
        ..cancel('again');

      expect(cancellation.isCancelled, isTrue);
      expect(cancellation.reason, 'superseded');
      expect(calls, 1);

      var lateCalls = 0;
      cancellation.addListener(() => lateCalls++);
      expect(lateCalls, 1);
    });

    test('removeListener prevents notification', () {
      final cancellation = RequestCancellation();
      var calls = 0;
      void listener() => calls++;

      cancellation
        ..addListener(listener)
        ..removeListener(listener)
        ..cancel();

      expect(calls, 0);
    });
  });

  group('CandidateSearchFailure', () {
    test('supports value equality and exhaustive pattern matching', () {
      const variants = <CandidateSearchFailure>[
        CandidateSearchFailure.network(),
        CandidateSearchFailure.cancelled(),
        CandidateSearchFailure.notFound(),
        CandidateSearchFailure.invalidResponse(),
        CandidateSearchFailure.server(statusCode: 500, backendMessage: 'Boom'),
      ];

      expect(variants.first, const CandidateSearchFailure.network());
      expect(
        variants.last,
        const CandidateSearchFailure.server(
          statusCode: 500,
          backendMessage: 'Boom',
        ),
      );
      expect(
        variants.map(
          (f) => switch (f) {
            NetworkCandidateSearchFailure() => 'network',
            CancelledCandidateSearchFailure() => 'cancelled',
            NotFoundCandidateSearchFailure() => 'notFound',
            InvalidResponseCandidateSearchFailure() => 'invalidResponse',
            ServerCandidateSearchFailure() => 'server',
          },
        ),
        ['network', 'cancelled', 'notFound', 'invalidResponse', 'server'],
      );
    });
  });

  group('CandidateSearchLookupsEntity', () {
    test('holds topCountries and popularProfessions with value equality', () {
      const a = CandidateSearchLookupsEntity(
        topCountries: [CountryEntity(id: 1, name: 'Egypt')],
        popularProfessions: [ProfessionEntity(id: 2, name: 'Engineer')],
      );
      const b = CandidateSearchLookupsEntity(
        topCountries: [CountryEntity(id: 1, name: 'Egypt')],
        popularProfessions: [ProfessionEntity(id: 2, name: 'Engineer')],
      );

      expect(a, equals(b));
      expect(a.topCountries, hasLength(1));
      expect(a.popularProfessions, hasLength(1));
    });
  });
}
