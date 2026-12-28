import 'package:flutter_test/flutter_test.dart';
import 'package:m_kemet/features/candidate_search/data/models/search/paginated_candidates_model.dart';

Map<String, dynamic> _candidateJson(int id) => {
  'id': id,
  'name': 'Candidate $id',
  'profession_title': 'Engineer',
};

void main() {
  group('PaginatedCandidatesModel', () {
    test('parses data List with links.next and meta', () {
      final model = PaginatedCandidatesModel.fromApiResponse(
        {
          'data': [_candidateJson(1), 'ignore-non-map'],
          'links': {'next': 'https://api.example.com?page=2'},
          'meta': {'current_page': '1', 'last_page': '3', 'total': '25'},
        },
        requestedPage: 1,
        requestedPerPage: 10,
      );

      expect(model.candidates.map((c) => c.id), ['1']);
      expect(model.currentPage, 1);
      expect(model.lastPage, 3);
      expect(model.total, 25);
      expect(model.hasMore, isTrue);

      final entity = model.toEntity();
      expect(entity.candidates, model.candidates);
      expect(entity.currentPage, 1);
      expect(entity.lastPage, 3);
      expect(entity.total, 25);
      expect(entity.hasMore, isTrue);
    });

    test('parses nested data.data, candidates key, and top-level List', () {
      final nested = PaginatedCandidatesModel.fromApiResponse(
        {
          'data': {
            'data': [_candidateJson(2)],
            'current_page': 2,
            'last_page': 2,
            'total': 12,
          },
        },
        requestedPage: 2,
        requestedPerPage: 10,
      );
      expect(nested.candidates.map((c) => c.id), ['2']);
      expect(nested.hasMore, isFalse);

      final byKey = PaginatedCandidatesModel.fromApiResponse(
        {
          'candidates': [_candidateJson(3)],
          'next_page_url': 'https://api.example.com?page=2',
        },
        requestedPage: 1,
        requestedPerPage: 10,
      );
      expect(byKey.candidates.map((c) => c.id), ['3']);
      expect(byKey.hasMore, isTrue);

      final topLevel = PaginatedCandidatesModel.fromApiResponse(
        [_candidateJson(4)],
        requestedPage: 1,
        requestedPerPage: 1,
      );
      expect(topLevel.candidates.map((c) => c.id), ['4']);
      expect(topLevel.hasMore, isTrue);
    });

    test('handles null/unexpected payloads defensively', () {
      final empty = PaginatedCandidatesModel.fromApiResponse(
        null,
        requestedPage: 3,
        requestedPerPage: 10,
      );
      expect(empty.candidates, isEmpty);
      expect(empty.currentPage, 3);
      expect(empty.hasMore, isFalse);
    });
  });
}
