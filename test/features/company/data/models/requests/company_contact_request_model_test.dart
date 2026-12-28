import 'package:flutter_test/flutter_test.dart';
import 'package:m_kemet/features/company/data/models/requests/company_contact_request_model.dart';

void main() {
  group('CompanyContactRequestModel', () {
    test(
      'parses nested candidate and falls back to candidate name/profession',
      () {
        final model = CompanyContactRequestModel.fromJson({
          'id': '15',
          'code': 'REQ-15',
          'status': 'approved',
          'status_label': 'Approved',
          'request_date': '2026-01-01',
          'notes': 'Call at 10 AM',
          'candidate': {
            'id': 7,
            'name': 'Mohamed Hassan',
            'profession_title': 'Carpenter',
          },
        });

        expect(model.id, 15);
        expect(model.code, 'REQ-15');
        expect(model.name, 'Mohamed Hassan');
        expect(model.profession, 'Carpenter');
        expect(model.status, 'approved');
        expect(model.candidate?.id, '7');

        final entity = model.toEntity();
        expect(entity.id, 15);
        expect(entity.name, 'Mohamed Hassan');
        expect(CompanyContactRequestModel.fromEntity(entity), model);

        final json = model.toJson();
        expect(json['id'], 15);
        expect(json['name'], 'Mohamed Hassan');
        expect(json['notes'], 'Call at 10 AM');
      },
    );

    test('defaults missing status_label to empty string', () {
      final model = CompanyContactRequestModel.fromJson({
        'id': 1,
        'name': 'Ali',
        'profession': 'Driver',
      });
      expect(model.status, 'pending');
      expect(model.statusLabel, '');
    });
  });
}
