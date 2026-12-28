import 'package:dio/dio.dart';
import 'package:fpdart/fpdart.dart';
import 'package:m_kemet/core/error/exceptions.dart';
import 'package:m_kemet/core/network/request_cancellation.dart';
import 'package:m_kemet/features/notifications/data/datasources/notifications_remote_data_source.dart';
import 'package:m_kemet/features/notifications/domain/entities/notifications/notification_entity.dart';
import 'package:m_kemet/features/notifications/domain/entities/shared/notifications_failure.dart';
import 'package:m_kemet/features/notifications/domain/repositories/notifications_repository.dart';

final class NotificationsRepositoryImpl implements NotificationsRepository {
  final NotificationsRemoteDataSource remoteDataSource;

  NotificationsRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<NotificationsFailure, List<NotificationEntity>>>
  getNotifications({RequestCancellation? cancellation}) => _guard(
    cancellation: cancellation,
    run: (cancelToken) async {
      final models = await remoteDataSource.getNotifications(
        cancelToken: cancelToken,
      );
      return models.map((m) => m.toEntity()).toList();
    },
  );

  @override
  Future<Either<NotificationsFailure, void>> markAsRead(
    String notificationId,
  ) => _guard(run: (_) => remoteDataSource.markAsRead(notificationId));

  @override
  Future<Either<NotificationsFailure, void>> markAllAsRead() =>
      _guard(run: (_) => remoteDataSource.markAllAsRead());

  @override
  Future<Either<NotificationsFailure, void>> deleteNotification(
    String notificationId,
  ) => _guard(run: (_) => remoteDataSource.deleteNotification(notificationId));

  @override
  Future<Either<NotificationsFailure, void>> deleteAllNotifications() =>
      _guard(run: (_) => remoteDataSource.deleteAllNotifications());

  @override
  Future<Either<NotificationsFailure, bool>> getNotificationStatus() =>
      _guard(run: (_) => remoteDataSource.getNotificationStatus());

  @override
  Future<Either<NotificationsFailure, bool>> setNotificationStatus(
    bool enable,
  ) => _guard(
    run: (_) => enable
        ? remoteDataSource.turnOnNotifications()
        : remoteDataSource.turnOffNotifications(),
  );

  Future<Either<NotificationsFailure, T>> _guard<T>({
    required Future<T> Function(CancelToken? cancelToken) run,
    RequestCancellation? cancellation,
  }) async {
    CancelToken? cancelToken;
    void Function()? listener;
    if (cancellation != null) {
      if (cancellation.isCancelled) {
        return const Left(NotificationsFailure.cancelled());
      }
      cancelToken = CancelToken();
      listener = () {
        if (!cancelToken!.isCancelled) cancelToken.cancel();
      };
      cancellation.addListener(listener);
    }

    try {
      final result = await run(cancelToken);
      return Right(result);
    } on DioException catch (e) {
      return Left(_mapDioException(e));
    } on ServerException catch (e) {
      return Left(_mapServerException(e));
    } on FormatException {
      return const Left(NotificationsFailure.invalidResponse());
    } on Object {
      return const Left(NotificationsFailure.server());
    } finally {
      if (cancellation != null && listener != null) {
        cancellation.removeListener(listener);
      }
    }
  }

  NotificationsFailure _mapDioException(DioException e) {
    final error = e.error;
    if (error is ServerException) return _mapServerException(error);
    return switch (e.type) {
      DioExceptionType.cancel => const NotificationsFailure.cancelled(),
      DioExceptionType.connectionTimeout ||
      DioExceptionType.receiveTimeout ||
      DioExceptionType.sendTimeout ||
      DioExceptionType.connectionError => const NotificationsFailure.network(),
      DioExceptionType.badResponse => switch (e.response?.statusCode) {
        404 => const NotificationsFailure.notFound(),
        _ => NotificationsFailure.server(statusCode: e.response?.statusCode),
      },
      _ => const NotificationsFailure.server(),
    };
  }

  NotificationsFailure _mapServerException(ServerException e) {
    if (e is CancelledException) return const NotificationsFailure.cancelled();
    if (e is NetworkException) return const NotificationsFailure.network();
    if (e is NotFoundException || e.statusCode == 404) {
      return const NotificationsFailure.notFound();
    }
    final msg = e.message.trim();
    return NotificationsFailure.server(
      statusCode: e.statusCode,
      backendMessage: msg.isEmpty ? null : msg,
    );
  }
}
