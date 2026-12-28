import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:m_kemet/core/network/api_endpoints.dart';
import 'package:m_kemet/core/network/interceptors/auth_interceptor.dart';
import 'package:m_kemet/core/network/interceptors/error_interceptor.dart';
import 'package:m_kemet/core/network/interceptors/stability_interceptor.dart';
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
    // ignore: avoid_redundant_argument_values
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
        PrettyDioLogger(
          requestBody: true,
          compact: false,
          logPrint: _redactedLog,
        ),
      );
    }
  }

  final LogRedactor _redactor = LogRedactor();

  void _redactedLog(Object object) {
    for (final line in object.toString().split('\n')) {
      debugPrint(_redactor.redact(line));
    }
  }
}

/// Stateful line-by-line redactor for [PrettyDioLogger] output.
///
/// Handles single-line quoted JSON fields, multiline wrapped quoted values
/// (such as long JWTs), compact unquoted maps, and header lines.
@visibleForTesting
class LogRedactor {
  static const String _sensitiveKeys =
      'password|password_confirmation|code|otp|token|access_token|'
      'refresh_token|fcm_token|id_token|jwt|authorization|api_key|secret';

  static final RegExp _quotedSingleLinePattern = RegExp(
    '("(?:$_sensitiveKeys)"\\s*:\\s*)"(?:\\\\.|[^"\\\\])*"',
    caseSensitive: false,
  );

  static final RegExp _quotedMultilineStartPattern = RegExp(
    '("(?:$_sensitiveKeys)"\\s*:\\s*)"(?:\\\\.|[^"\\\\])*\$',
    caseSensitive: false,
  );

  static final RegExp _unquotedPattern = RegExp(
    '((?<!")\\b(?:$_sensitiveKeys)\\b(?!")\\s*:\\s*)(?!")([^,}\\]\\r\\n]+)',
    caseSensitive: false,
  );

  static final RegExp _nextKeyOrBorderPattern = RegExp(
    r'^(?:[╚╔╟╠╣═]|[║\s]*"[^"]+"\s*:)',
  );

  static final RegExp _leadingPrefixPattern = RegExp(r'^([║\s]*)');

  static final RegExp _closingQuotePattern = RegExp(r'(?<!\\)"');

  bool _inRedactedMultilineValue = false;

  String redact(String line) {
    if (_inRedactedMultilineValue) {
      if (_nextKeyOrBorderPattern.hasMatch(line)) {
        _inRedactedMultilineValue = false;
      } else {
        if (_closingQuotePattern.hasMatch(line)) {
          _inRedactedMultilineValue = false;
        }
        final prefix = _leadingPrefixPattern.firstMatch(line)?.group(1) ?? '';
        return '$prefix***';
      }
    }

    if (_quotedMultilineStartPattern.hasMatch(line)) {
      _inRedactedMultilineValue = true;
      return line.replaceFirstMapped(
        _quotedMultilineStartPattern,
        (match) => '${match[1]}"***",',
      );
    }

    final result = line.replaceAllMapped(
      _quotedSingleLinePattern,
      (match) => '${match[1]}"***"',
    );
    return result.replaceAllMapped(
      _unquotedPattern,
      (match) => '${match[1]}***',
    );
  }
}
