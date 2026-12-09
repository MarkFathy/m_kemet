import 'package:dio/dio.dart';
import 'package:m_kemet/src/core/services/internet_connection_service.dart';

/// Feeds real Dio round-trip latency and failure signals into
/// [IInternetConnectionService] so HTTP traffic participates in stability
/// tracking alongside the background reachability probe.
class StabilityInterceptor extends Interceptor {
  StabilityInterceptor(this._service);

  /// Set `options.extra[skipKey] = true` to exclude a request from tracking.
  static const String skipKey = 'skipStability';
  static const String _startTimeKey = 'stability_startTime';

  final IInternetConnectionService _service;

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    if (options.extra[skipKey] != true) {
      options.extra[_startTimeKey] = DateTime.now().millisecondsSinceEpoch;
    }
    handler.next(options);
  }

  @override
  void onResponse(
    Response<dynamic> response,
    ResponseInterceptorHandler handler,
  ) {
    _reportElapsed(response.requestOptions);
    handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    final options = err.requestOptions;
    if (options.extra[skipKey] == true) {
      handler.next(err);
      return;
    }

    switch (err.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        _reportElapsed(options);
        _service.reportRequestFailure();
      case DioExceptionType.connectionError:
        // A fast refusal is not a slow response — failure signal only.
        _service.reportRequestFailure();
      case DioExceptionType.badResponse:
        // 4xx/5xx still completed a real network round-trip.
        _reportElapsed(options);
      case DioExceptionType.cancel:
      case DioExceptionType.badCertificate:
      case DioExceptionType.transformTimeout:
      case DioExceptionType.unknown:
        break;
    }

    handler.next(err);
  }

  void _reportElapsed(RequestOptions options) {
    final start = options.extra[_startTimeKey];
    if (start is! int) return;
    _service.reportLatency(DateTime.now().millisecondsSinceEpoch - start);
  }
}
