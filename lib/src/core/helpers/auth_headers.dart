import 'package:m_kemet/src/core/services/session_manager.dart';

/// Bearer headers for protected media. Empty when logged out.
Map<String, String> authHeaders() {
  final token = SessionManager.cachedAccessToken;
  if (token == null || token.isEmpty) return const {};
  return {'Authorization': 'Bearer $token'};
}
