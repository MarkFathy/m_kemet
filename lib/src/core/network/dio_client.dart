import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:m_kemet/src/core/network/api_endpoints.dart';
import 'package:m_kemet/src/core/network/auth_interceptor.dart';
import 'package:m_kemet/src/core/network/error_interceptor.dart';
import 'package:m_kemet/src/core/network/stability_interceptor.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

/// Central Dio HTTP client for the app.
///
/// Register as a [LazySingleton] via GetIt:
/// ```dart
/// sl.registerLazySingleton(DioClient.new);
/// ```
/// Then inject into any RemoteDataSource with `sl<DioClient>().dio`.
class DioClient {
  DioClient({StabilityInterceptor? stabilityInterceptor}) {
    dio = Dio(_baseOptions());
    _bareDio = Dio(_baseOptions());
    _addInterceptors(stabilityInterceptor);
  }

  late final Dio dio;

  /// Interceptor-free client used by [AuthInterceptor] for token refresh and
  /// request retry. Reused for the whole app lifetime — never allocated per
  /// request.
  late final Dio _bareDio;

  static BaseOptions _baseOptions() => BaseOptions(
    baseUrl: ApiEndpoints.baseUrl,
    connectTimeout: const Duration(seconds: 30),
    receiveTimeout: const Duration(seconds: 60),
    sendTimeout: const Duration(seconds: 60),
    headers: {'Content-Type': 'application/json', 'Accept': 'application/json'},
  );

  void _addInterceptors(StabilityInterceptor? stabilityInterceptor) {
    // 0. Stability — real round-trip latency + failure signals. Runs first so
    //    it observes raw DioException types before they are mapped.
    if (stabilityInterceptor != null) {
      dio.interceptors.insert(0, stabilityInterceptor);
    }

    // 1. Auth — attaches Bearer token, refreshes on 401, retries once
    dio.interceptors.add(AuthInterceptor(_bareDio));

    // 2. Error — converts DioException → typed ServerException
    dio.interceptors.add(ErrorInterceptor());

    // 3. Pretty Logger — debug builds only, with credentials redacted.
    if (kDebugMode) {
      dio.interceptors.add(
        PrettyDioLogger(requestBody: true, logPrint: _redactedLog),
      );
    }
  }

  static final RegExp _secretPattern = RegExp(
    r'("(?:password|password_confirmation|code|otp|token|access_token|refresh_token|fcm_token)"\s*:\s*)"[^"]*"',
    caseSensitive: false,
  );

  static void _redactedLog(Object object) {
    debugPrint(
      object.toString().replaceAllMapped(
        _secretPattern,
        (match) => '${match[1]}"***"',
      ),
    );
  }

  /// Re-attaches [interceptor] when Dio was constructed before the service
  /// locator registered it. Idempotent.
  void attachStabilityInterceptor(StabilityInterceptor interceptor) {
    if (dio.interceptors.every((i) => i is! StabilityInterceptor)) {
      dio.interceptors.insert(0, interceptor);
    }
  }
}
