import 'package:flutter_test/flutter_test.dart';
import 'package:m_kemet/core/network/dio_client.dart';

void main() {
  group('LogRedactor', () {
    test('redacts single-line quoted secret fields', () {
      final redactor = LogRedactor();
      expect(
        redactor.redact('║   "password": "mySecretPassword",'),
        '║   "password": "***",',
      );
      expect(
        redactor.redact('║   "name": "Alice"'),
        '║   "name": "Alice"',
      );
    });

    test('redacts wrapped multiline quoted JWT values until closing quote', () {
      final redactor = LogRedactor();
      final lines = [
        '║   "access_token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.',
        '║     eyJzdWIiOiIxMjM0NTY3ODkwIiwibmFtZSI6IkpvaG4gRG9lIiwiaWF0IjoxNTE2MjM5MDIyfQ.',
        '║     SflKxwRJSMeKKF2QT4fwpMeJf36POk6yJV_adQssw5c",',
        '║   "user_id": 42',
      ];

      final redacted = lines.map(redactor.redact).toList();

      expect(redacted[0], '║   "access_token": "***",');
      expect(redacted[1], '║     ***');
      expect(redacted[2], '║     ***');
      expect(redacted[3], '║   "user_id": 42');
    });

    test('redacts unquoted compact map entries while preserving non-secret keys', () {
      final redactor = LogRedactor();
      final result = redactor.redact(
        '║  {access_token: secret123, password: pw, name: Alice}',
      );

      expect(result, isNot(contains('secret123')));
      expect(result, isNot(contains(': pw')));
      expect(result, contains('access_token: ***'));
      expect(result, contains('password: ***'));
      expect(result, contains('name: Alice'));
    });

    test('redacts unquoted Bearer Authorization header values', () {
      final redactor = LogRedactor();
      final result = redactor.redact(
        '╟ Authorization: Bearer eyJhbGciOiJIUzI1NiJ9.payload.sig',
      );

      expect(result, isNot(contains('eyJhbGciOiJIUzI1NiJ9')));
      expect(result, contains('***'));
    });
  });
}
