import 'package:flutter_test/flutter_test.dart';
import 'package:m_kemet/src/core/network/api_endpoints.dart';
import 'package:m_kemet/src/core/network/auth_headers.dart';
import 'package:m_kemet/src/core/services/session_manager.dart';

void main() {
  tearDown(() => SessionManager.updateCachedAccessToken(null));

  test('attaches Bearer token only for https URLs on the API host', () {
    SessionManager.updateCachedAccessToken('secret-jwt');

    expect(
      authHeaders('${ApiEndpoints.baseUrl}/storage/avatar.jpg'),
      {'Authorization': 'Bearer secret-jwt'},
    );
    expect(authHeaders('https://cdn.example.com/avatar.jpg'), isEmpty);
    expect(authHeaders('http://m-kemet.aqarmousa.com/avatar.jpg'), isEmpty);
    expect(authHeaders(''), isEmpty);
    expect(authHeaders(':::invalid-uri:::'), isEmpty);
  });

  test('returns empty map when logged out', () {
    SessionManager.updateCachedAccessToken(null);
    expect(authHeaders('${ApiEndpoints.baseUrl}/storage/avatar.jpg'), isEmpty);
  });
}
