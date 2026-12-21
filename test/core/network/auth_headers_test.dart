import 'package:flutter_test/flutter_test.dart';
import 'package:m_kemet/core/network/auth_headers.dart';
import 'package:m_kemet/core/services/session_manager.dart';

void main() {
  const testHost = 'api.example.com';
  const testBaseUrl = 'https://$testHost';

  tearDown(() => SessionManager.updateCachedAccessToken(null));

  test('attaches Bearer token only for https URLs on the API host', () {
    SessionManager.updateCachedAccessToken('secret-jwt');

    expect(
      authHeaders('$testBaseUrl/storage/avatar.jpg', apiHost: testHost),
      {'Authorization': 'Bearer secret-jwt'},
    );
    expect(
      authHeaders('https://cdn.example.com/avatar.jpg', apiHost: testHost),
      isEmpty,
    );
    expect(
      authHeaders('http://$testHost/avatar.jpg', apiHost: testHost),
      isEmpty,
    );
    expect(authHeaders('', apiHost: testHost), isEmpty);
    expect(authHeaders(':::invalid-uri:::', apiHost: testHost), isEmpty);
    expect(
      authHeaders('$testBaseUrl/storage/avatar.jpg', apiHost: ''),
      isEmpty,
    );
  });

  test('returns empty map when logged out', () {
    SessionManager.updateCachedAccessToken(null);
    expect(
      authHeaders('$testBaseUrl/storage/avatar.jpg', apiHost: testHost),
      isEmpty,
    );
  });
}
