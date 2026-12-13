class ServerException implements Exception {
  final int statusCode;
  final bool success;
  final String message;
  final List<String>? validationIssues;
  final Map<String, dynamic>? responseData;
  final int? retryAfterSeconds;

  const ServerException(
    this.statusCode,
    this.message,
    this.validationIssues, {
    this.success = false,
    this.responseData,
    this.retryAfterSeconds,
  });
}

class FetchDataException extends ServerException {
  const FetchDataException(
    super.statusCode,
    super.message,
    super.validationIssues, {
    super.success,
    super.responseData,
    super.retryAfterSeconds,
  });
}

class BadRequestException extends ServerException {
  const BadRequestException(
    super.statusCode,
    super.message,
    super.validationIssues, {
    super.success,
    super.responseData,
    super.retryAfterSeconds,
  });
}

class UnauthorizedException extends ServerException {
  const UnauthorizedException(
    super.statusCode,
    super.message,
    super.validationIssues, {
    super.success,
    super.responseData,
    super.retryAfterSeconds,
  });
}

class NotFoundException extends ServerException {
  const NotFoundException(
    super.statusCode,
    super.message,
    super.validationIssues, {
    super.success,
    super.responseData,
    super.retryAfterSeconds,
  });
}

class ConflictException extends ServerException {
  const ConflictException(
    super.statusCode,
    super.message,
    super.validationIssues, {
    super.success,
    super.responseData,
    super.retryAfterSeconds,
  });
}

/// Thrown when the device has a network interface but cannot reach the server.
/// Causes: Failed host lookup (DNS), connection refused, SSL error, send/receive timeout.
/// NOTE: This is different from [NoInternetException] — the user may have WiFi
/// but the server is unreachable.
class NetworkException extends ServerException {
  final NetworkErrorKind kind;

  const NetworkException(this.kind, {String message = ''})
    : super(0, message, null);
}

enum NetworkErrorKind {
  /// Device has no network interface at all.
  noInternet,

  /// DNS / host-lookup failure ("Failed host lookup").
  hostUnreachable,

  /// Request timed out before connecting.
  connectionTimeout,

  /// Request was sent but response never arrived in time.
  receiveTimeout,

  /// Data timed out while sending (large upload).
  sendTimeout,

  /// Any other lower-level connection error.
  unknown,
}

/// Result of a request aborted via [CancelToken]. Never user-facing.
class CancelledException extends ServerException {
  const CancelledException() : super(0, '', null);
}

class CacheException implements Exception {}
