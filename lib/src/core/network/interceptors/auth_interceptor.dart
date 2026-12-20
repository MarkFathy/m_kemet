import 'dart:async';

import 'package:dio/dio.dart';
import 'package:m_kemet/src/core/navigation/named_routes.dart';
import 'package:m_kemet/src/core/navigation/navigator.dart';
import 'package:m_kemet/src/core/network/api_endpoints.dart';
import 'package:m_kemet/src/core/services/session_manager.dart';
import 'package:m_kemet/src/core/storage/cache_service.dart';
import 'package:m_kemet/src/features/auth/data/models/auth_response_model.dart';

/// Adds an Authorization Bearer token to requests and refreshes it once on a
/// 401 Unauthorized using a queued (concurrency-safe) strategy.
///
/// Refresh + retry both go through [bareDio], a single interceptor-free client
/// shared for the app lifetime, so no client is allocated per request.
class AuthInterceptor extends QueuedInterceptor {
  AuthInterceptor(this._bareDio);

  final Dio _bareDio;

  /// Set once a forced logout starts; reset when a new token is attached, so a
  /// burst of 401s navigates to login exactly once per expired session.
  bool _forceLogoutPending = false;

  /// Marks a request that was already retried after a token refresh, so a
  /// second 401 cannot trigger an infinite refresh loop.
  static const String _retriedKey = '_auth_retried';

  @override
  void onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final token = SessionManager.cachedAccessToken;
    if (token != null && token.isNotEmpty) {
      options.headers['Authorization'] = 'Bearer $token';
      _forceLogoutPending = false;
    }

    final lang = (CacheStorage.read('app_language') as String?) ?? 'ar';
    options.headers['Accept-Language'] = lang;
    options.headers['Accept'] = 'application/json';

    handler.next(options);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {
    // Only intercept 401 Unauthorized responses
    if (err.response?.statusCode != 401) {
      return handler.next(err);
    }

    final path = err.requestOptions.path;

    // Do NOT refresh token for auth/public endpoints
    final isAuthEndpoint =
        path.contains(ApiEndpoints.login) ||
        path.contains(ApiEndpoints.registerCandidate) ||
        path.contains(ApiEndpoints.registerCompany) ||
        path.contains(ApiEndpoints.forgotPassword) ||
        path.contains(ApiEndpoints.verifyOtp) ||
        path.contains(ApiEndpoints.resendOtp) ||
        path.contains(ApiEndpoints.verifyResetOtp) ||
        path.contains(ApiEndpoints.resetPassword) ||
        path.contains(ApiEndpoints.logout) ||
        path == ApiEndpoints.fcmToken;

    if (isAuthEndpoint) {
      return handler.next(err);
    }

    // If the failed request was the refresh-token endpoint itself, the refresh
    // token has expired.
    if (path.contains(ApiEndpoints.refreshToken)) {
      await _handleForceLogout();
      return handler.next(err);
    }

    // Already retried once → give up to avoid a refresh loop.
    if (err.requestOptions.extra[_retriedKey] == true) {
      return handler.next(err);
    }

    String? tokenToRetryWith;

    try {
      final currentAccessToken = await SecureStorage.read(
        SessionManager.accessTokenKey,
      );
      final requestAuthHeader = err.requestOptions.headers['Authorization']
          ?.toString();
      final requestToken = requestAuthHeader?.replaceFirst('Bearer ', '');

      // Another queued request may already have refreshed the token.
      if (currentAccessToken != null &&
          currentAccessToken.isNotEmpty &&
          requestToken != null &&
          currentAccessToken != requestToken) {
        tokenToRetryWith = currentAccessToken;
      } else {
        final refreshToken = await SecureStorage.read(
          SessionManager.refreshTokenKey,
        );
        if (refreshToken == null || refreshToken.isEmpty) {
          await _handleForceLogout();
          return handler.next(err);
        }

        final refreshResponse = await _bareDio.post<dynamic>(
          ApiEndpoints.refreshToken,
          data: {'refresh_token': refreshToken},
        );

        if (refreshResponse.statusCode == 200 ||
            refreshResponse.statusCode == 201) {
          final data = refreshResponse.data;
          if (data is Map<String, dynamic>) {
            final authModel = AuthResponseModel.fromJson(data);
            final newAccessToken = authModel.accessToken;
            final newRefreshToken = authModel.refreshToken;

            if (newAccessToken != null && newAccessToken.isNotEmpty) {
              await SecureStorage.write(
                SessionManager.accessTokenKey,
                newAccessToken,
              );
              SessionManager.updateCachedAccessToken(newAccessToken);
              if (newRefreshToken != null && newRefreshToken.isNotEmpty) {
                await SecureStorage.write(
                  SessionManager.refreshTokenKey,
                  newRefreshToken,
                );
              }
              tokenToRetryWith = newAccessToken;
            }
          }
        }

        if (tokenToRetryWith == null) {
          await _handleForceLogout();
          return handler.next(err);
        }
      }
    } on DioException catch (refreshErr) {
      // Only force logout if the server explicitly rejected the refresh token.
      final status = refreshErr.response?.statusCode;
      if (status == 401 || status == 403) {
        await _handleForceLogout();
      }
      return handler.next(err);
    } on Object catch (_) {
      return handler.next(err);
    }

    // Retry the original request. Errors here must not log the user out after a
    // successful token refresh.
    try {
      err.requestOptions.headers['Authorization'] = 'Bearer $tokenToRetryWith';
      err.requestOptions.extra[_retriedKey] = true;
      final retryResponse = await _retryRequest(err.requestOptions);
      return handler.resolve(retryResponse);
    } on DioException catch (retryErr) {
      return handler.next(retryErr);
    } on Object catch (_) {
      return handler.next(err);
    }
  }

  Future<void> _handleForceLogout() async {
    if (_forceLogoutPending) return;
    _forceLogoutPending = true;
    await SessionManager.clearSession();
    unawaited(Go.offAllNamed(NamedRoutes.login));
  }

  Future<Response<dynamic>> _retryRequest(RequestOptions requestOptions) {
    dynamic data = requestOptions.data;
    if (data is FormData) {
      data = data.clone();
    }

    return _bareDio.request<dynamic>(
      requestOptions.path,
      data: data,
      queryParameters: requestOptions.queryParameters,
      cancelToken: requestOptions.cancelToken,
      onSendProgress: requestOptions.onSendProgress,
      onReceiveProgress: requestOptions.onReceiveProgress,
      options: Options(
        method: requestOptions.method,
        headers: requestOptions.headers,
        contentType: requestOptions.contentType,
        responseType: requestOptions.responseType,
        extra: requestOptions.extra,
        // Uploads set 5–10 minute timeouts; retrying with the 60 s defaults
        // aborts long transfers.
        sendTimeout: requestOptions.sendTimeout,
        receiveTimeout: requestOptions.receiveTimeout,
      ),
    );
  }
}
