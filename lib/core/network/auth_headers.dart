import 'package:m_kemet/core/network/api_endpoints.dart';
import 'package:m_kemet/core/services/session_manager.dart';

final String _apiHost = Uri.parse(ApiEndpoints.baseUrl).host;

/// Bearer headers for protected media on the API host over HTTPS.
/// Returns an empty map when logged out or when [url] targets any other host.
Map<String, String> authHeaders(String url, {String? apiHost}) {
  final uri = Uri.tryParse(url);
  final expectedHost = apiHost ?? _apiHost;
  if (uri == null ||
      uri.scheme != 'https' ||
      expectedHost.isEmpty ||
      uri.host != expectedHost) {
    return const {};
  }
  final token = SessionManager.cachedAccessToken;
  if (token == null || token.isEmpty) return const {};
  return {'Authorization': 'Bearer $token'};
}
