import 'package:freezed_annotation/freezed_annotation.dart';

part 'notifications_failure.freezed.dart';

@freezed
sealed class NotificationsFailure with _$NotificationsFailure {
  const factory NotificationsFailure.network() = NetworkNotificationsFailure;
  const factory NotificationsFailure.cancelled() =
      CancelledNotificationsFailure;
  const factory NotificationsFailure.notFound() = NotFoundNotificationsFailure;
  const factory NotificationsFailure.invalidResponse() =
      InvalidResponseNotificationsFailure;
  const factory NotificationsFailure.server({
    int? statusCode,
    String? backendMessage,
  }) = ServerNotificationsFailure;
}
