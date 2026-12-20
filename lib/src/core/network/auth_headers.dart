import 'package:m_kemet/src/core/network/api_endpoints.dart';
import 'package:m_kemet/src/core/services/session_manager.dart';

final String _apiHost = Uri.parse(ApiEndpoints.baseUrl).host;

/// Bearer headers for protected media on the API host over HTTPS.
/// Returns an empty map when logged out or when [url] targets any other host.
Map<String, String> authHeaders(String url) {
  final uri = Uri.tryParse(url);
  if (uri == null || uri.scheme != 'https' || uri.host != _apiHost) {
    return const {};
  }
  final token = SessionManager.cachedAccessToken;
  if (token == null || token.isEmpty) return const {};
  return {'Authorization': 'Bearer $token'};
}
