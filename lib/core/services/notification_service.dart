import 'dart:async';
import 'dart:math';

import 'package:awesome_notifications/awesome_notifications.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:m_kemet/core/di/notifications_di.dart';
import 'package:m_kemet/core/di/service_locator.dart';
import 'package:m_kemet/core/navigation/named_routes.dart';
import 'package:m_kemet/core/navigation/navigator.dart';
import 'package:m_kemet/core/network/api_endpoints.dart';
import 'package:m_kemet/core/network/dio_client.dart';
import 'package:m_kemet/core/services/cache_service.dart';
import 'package:m_kemet/core/services/session_manager.dart';
import 'package:m_kemet/core/theme/color_manager.dart';
import 'package:m_kemet/firebase_options.dart';
import 'package:material_ui/material_ui.dart';

void _debugLog(String message) {
  if (kDebugMode) {
    debugPrint(message);
  }
}

/// Top-level background message handler for FCM
@pragma('vm:entry-point')
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  _debugLog(
    '[NotificationService] Background message received: ${message.messageId}',
  );
}

class NotificationService {
  static final NotificationService _instance = NotificationService._internal();
  factory NotificationService() => _instance;
  NotificationService._internal();

  static const String channelKey = 'basic_channel';
  static const String notificationSettingKey = 'user_notifications_enabled';

  /// Notifier triggered whenever a push notification is received to allow real-time UI updates
  static final ValueNotifier<int> notificationTriggerNotifier =
      ValueNotifier<int>(0);

  bool isSplashActive = false;
  Map<String, dynamic>? _pendingNotificationData;
  bool _consumingPendingRoute = false;
  bool _fcmListenersAttached = false;
  StreamSubscription<RemoteMessage>? _onMessageSub;
  StreamSubscription<RemoteMessage>? _onMessageOpenedSub;
  StreamSubscription<String>? _onRegisteredSub;

  Future<void>? _initializing;

  /// Initialize Awesome Notifications & Firebase Cloud Messaging.
  ///
  /// Idempotent so concurrent callers (post-frame bootstrap, auth token sync)
  /// share a single initialization.
  Future<void> initialize() =>
      _initializing ??= _initialize().catchError((Object e, StackTrace st) {
        _initializing = null;
        Error.throwWithStackTrace(e, st);
      });

  Future<void> _initialize() async {
    // 1. Initialize Awesome Notifications Channels
    await AwesomeNotifications().initialize(null, [
      NotificationChannel(
        channelKey: channelKey,
        channelName: 'General Notifications',
        channelDescription: 'Notification channel for app updates and alerts',
        defaultColor: AppColors.notificationAccent,
        ledColor: Colors.white,
        importance: NotificationImportance.High,
        channelShowBadge: true,
        playSound: true,
        enableVibration: true,
      ),
    ], debug: kDebugMode);

    // 2. Request Local Notification Permissions
    await requestPermission();

    // 3. Register Action Received Listener
    await AwesomeNotifications().setListeners(
      onActionReceivedMethod: _onActionReceivedMethod,
    );

    // 4. Initialize Firebase Messaging
    await _initFirebaseMessaging();
  }

  /// Initialize Firebase Messaging handlers and listeners
  Future<void> _initFirebaseMessaging() async {
    try {
      final messaging = FirebaseMessaging.instance;

      // Request notification permissions for iOS / Android 13+
      final settings = await messaging.requestPermission();
      _debugLog(
        '[NotificationService] FCM AuthorizationStatus: ${settings.authorizationStatus}',
      );

      // Foreground notification presentation options (iOS)
      await messaging.setForegroundNotificationPresentationOptions(
        alert: true,
        badge: true,
        sound: true,
      );

      // Set background handler
      FirebaseMessaging.onBackgroundMessage(
        _firebaseMessagingBackgroundHandler,
      );

      if (!_fcmListenersAttached) {
        await _onMessageSub?.cancel();
        await _onMessageOpenedSub?.cancel();
        await _onRegisteredSub?.cancel();

        // Foreground message listener: display using AwesomeNotifications
        _onMessageSub = FirebaseMessaging.onMessage.listen((message) {
          _debugLog(
            '[NotificationService] Foreground message received: ${message.messageId}',
          );
          final notification = message.notification;
          if (notification != null) {
            unawaited(
              showLocalNotification(
                title: notification.title ?? '',
                body: notification.body ?? '',
                payload: message.data.map(
                  (key, value) => MapEntry(key, value.toString()),
                ),
              ),
            );
          }
          refreshNotificationsIfActive();
          notificationTriggerNotifier.value++;
        });

        // Handle message when app opened from background state
        _onMessageOpenedSub = FirebaseMessaging.onMessageOpenedApp.listen((
          message,
        ) {
          _debugLog(
            '[NotificationService] App opened from background via message: ${message.messageId}',
          );
          _handleNotificationClick(message.data);
        });

        // Listen for FCM registration / token updates
        _onRegisteredSub = messaging.onRegistered.listen((newToken) {
          _cachedFcmToken = newToken;
          _debugLog('[NotificationService] FCM Token registered');
          unawaited(syncFcmToken(newToken));
        });

        _fcmListenersAttached = true;

        // Handle message when app opened from terminated state
        final initialMessage = await messaging.getInitialMessage();
        if (initialMessage != null) {
          _debugLog(
            '[NotificationService] App launched from terminated state via message: ${initialMessage.messageId}',
          );
          _handleNotificationClick(initialMessage.data);
        }
      }

      // Register with FCM so onRegistered fires with the current token
      await messaging.register();
    } on Object catch (e) {
      _debugLog('[NotificationService] FCM init error: $e');
    }
  }

  String? _cachedFcmToken;
  String? _cachedDeviceId;

  /// Generates a cryptographically random persistent device ID.
  @visibleForTesting
  static String generateRandomDeviceId({Random? random}) {
    final rng = random ?? Random.secure();
    final buffer = StringBuffer('kemet_');
    for (var i = 0; i < 16; i++) {
      buffer.write(rng.nextInt(256).toRadixString(16).padLeft(2, '0'));
    }
    return buffer.toString();
  }

  /// Retrieve or generate a persistent unique Device ID that NEVER changes across restarts.
  Future<String> getDeviceId() async {
    // 1. In-memory cache
    if (_cachedDeviceId != null && _cachedDeviceId!.isNotEmpty) {
      return _cachedDeviceId!;
    }

    // 2. Persistent SharedPreferences (CacheStorage) - reliable across restarts
    try {
      final cachedPref = CacheStorage.read('device_unique_id');
      if (cachedPref is String && cachedPref.isNotEmpty) {
        _cachedDeviceId = cachedPref;
        return _cachedDeviceId!;
      }
    } on Object catch (_) {}

    // 3. Persistent SecureStorage fallback
    try {
      final cachedSecure = await SecureStorage.read('device_unique_id');
      if (cachedSecure != null && cachedSecure.isNotEmpty) {
        _cachedDeviceId = cachedSecure;
        await CacheStorage.write('device_unique_id', cachedSecure);
        return _cachedDeviceId!;
      }
    } on Object catch (_) {}

    // 4. Resolve stable per-device ID from platform (never Android Build.ID,
    //    which is shared across every device on the same OS build).
    String? hardwareId;
    try {
      final deviceInfo = DeviceInfoPlugin();
      if (!kIsWeb && defaultTargetPlatform == TargetPlatform.iOS) {
        final iosInfo = await deviceInfo.iosInfo;
        hardwareId = iosInfo.identifierForVendor != null
            ? 'ios_${iosInfo.identifierForVendor}'
            : null;
      } else if (!kIsWeb && defaultTargetPlatform == TargetPlatform.windows) {
        final winInfo = await deviceInfo.windowsInfo;
        hardwareId = 'win_${winInfo.deviceId.replaceAll(RegExp('[{}]'), '')}';
      }
    } on Object catch (e) {
      _debugLog('[NotificationService] Error reading hardware info: $e');
    }

    // 5. If no stable hardware ID (Android/Web/fallback), generate a random ID ONCE.
    final resolvedId = (hardwareId != null && hardwareId.isNotEmpty)
        ? hardwareId
        : generateRandomDeviceId();

    _cachedDeviceId = resolvedId;

    // 6. Save to BOTH storage systems so it NEVER changes again
    try {
      await CacheStorage.write('device_unique_id', resolvedId);
      await SecureStorage.write('device_unique_id', resolvedId);
    } on Object catch (e) {
      _debugLog('[NotificationService] Warning saving device ID: $e');
    }

    _debugLog('[NotificationService] Persistent Device ID initialized');
    return resolvedId;
  }

  /// Send guest FCM device token to backend: POST /api/fcm-token
  Future<bool> sendGuestFcmToken(String token, {String? deviceId}) async {
    try {
      final resolvedDeviceId = deviceId ?? await getDeviceId();
      _debugLog(
        '[NotificationService] Sending FCM token to guest endpoint: ${ApiEndpoints.fcmToken}',
      );
      final response = await sl<DioClient>().dio.post<dynamic>(
        ApiEndpoints.fcmToken,
        data: {'token': token, 'device_id': resolvedDeviceId},
      );
      _debugLog(
        '[NotificationService] Guest FCM token stored: ${response.statusCode}',
      );
      return response.statusCode == 200 || response.statusCode == 201;
    } on Object catch (e) {
      _debugLog('[NotificationService] Error sending guest FCM token: $e');
      return false;
    }
  }

  /// Send authenticated user FCM device token to backend: POST /api/fcm-token-user
  Future<bool> sendUserFcmToken(String token, {String? deviceId}) async {
    try {
      final resolvedDeviceId = deviceId ?? await getDeviceId();
      _debugLog(
        '[NotificationService] Sending FCM token to user endpoint: ${ApiEndpoints.fcmTokenUser}',
      );
      final response = await sl<DioClient>().dio.post<dynamic>(
        ApiEndpoints.fcmTokenUser,
        data: {'token': token, 'device_id': resolvedDeviceId},
      );
      _debugLog(
        '[NotificationService] User FCM token stored: ${response.statusCode}',
      );
      return response.statusCode == 200 || response.statusCode == 201;
    } on Object catch (e) {
      _debugLog('[NotificationService] Error sending user FCM token: $e');
      return false;
    }
  }

  /// Synchronize FCM device token with the backend.
  /// Automatically decides between user and guest endpoints based on current auth state.
  Future<bool> syncFcmToken([String? token]) async {
    try {
      final fcmToken = token ?? await getDeviceToken();
      if (fcmToken == null || fcmToken.trim().isEmpty) {
        _debugLog(
          '[NotificationService] FCM token is null or empty, skipping sync.',
        );
        return false;
      }

      final deviceId = await getDeviceId();
      final isLoggedIn = await SessionManager.isLoggedIn();
      _debugLog(
        '[NotificationService] Syncing FCM token (isLoggedIn: $isLoggedIn)...',
      );

      if (isLoggedIn) {
        return await sendUserFcmToken(fcmToken, deviceId: deviceId);
      } else {
        return await sendGuestFcmToken(fcmToken, deviceId: deviceId);
      }
    } on Object catch (e) {
      _debugLog('[NotificationService] Error in syncFcmToken: $e');
      return false;
    }
  }

  /// Get the current FCM Device Token
  Future<String?> getDeviceToken() async {
    if (_cachedFcmToken != null && _cachedFcmToken!.isNotEmpty) {
      return _cachedFcmToken;
    }
    try {
      await initialize();
      if (_cachedFcmToken != null && _cachedFcmToken!.isNotEmpty) {
        return _cachedFcmToken;
      }
      final messaging = FirebaseMessaging.instance;
      final tokenFuture = messaging.onRegistered.first
          .then<String?>((token) => token)
          .timeout(const Duration(seconds: 10), onTimeout: () => null);
      await messaging.register();
      final token = await tokenFuture;
      if (token != null && token.isNotEmpty) {
        _cachedFcmToken = token;
      }
      return token;
    } on Object catch (e) {
      _debugLog('[NotificationService] Error getting FCM token: $e');
      return null;
    }
  }

  /// Request permissions for local notifications
  Future<bool> requestPermission() async {
    final isAllowed = await AwesomeNotifications().isNotificationAllowed();
    if (!isAllowed) {
      return AwesomeNotifications().requestPermissionToSendNotifications();
    }
    return isAllowed;
  }

  /// Check if notifications are enabled by user preference
  bool isNotificationsEnabled() {
    final val = CacheStorage.read(notificationSettingKey);
    if (val is bool) return val;
    return true;
  }

  /// Enable or disable notifications
  Future<void> setNotificationsEnabled({required bool enable}) async {
    await CacheStorage.write(notificationSettingKey, enable);
    if (enable) {
      await requestPermission();
    }
  }

  /// Trigger a local custom notification programmatically
  Future<void> showLocalNotification({
    required String title,
    required String body,
    Map<String, String>? payload,
  }) async {
    if (!isNotificationsEnabled()) return;
    await AwesomeNotifications().createNotification(
      content: NotificationContent(
        id: DateTime.now().millisecondsSinceEpoch.remainder(100000),
        channelKey: channelKey,
        title: title,
        body: body,
        payload: payload,
      ),
    );
  }

  @pragma('vm:entry-point')
  static Future<void> _onActionReceivedMethod(
    ReceivedAction receivedAction,
  ) async {
    final payload = receivedAction.payload;
    if (payload != null) {
      _instance._handleNotificationClick(payload);
    }
  }

  /// Resolves the destination route for a tapped notification based on auth
  /// state and user role. Returns `null` when logged out.
  @visibleForTesting
  static NamedRoutes? resolveNotificationRoute({
    required Map<String, dynamic> data,
    required bool isLoggedIn,
    required String? userType,
  }) {
    if (!isLoggedIn) return null;
    final type = data['type']?.toString();
    if (type == 'contact_request' || type == 'request') {
      return userType == 'employer'
          ? NamedRoutes.companyMain
          : NamedRoutes.myContactRequests;
    }
    return NamedRoutes.notifications;
  }

  /// Handle notification tap action based on payload 'type'
  void _handleNotificationClick(Map<String, dynamic> data) {
    final type = data['type']?.toString();
    _debugLog('[NotificationService] Notification tapped with type: $type');
    _pendingNotificationData = Map<String, dynamic>.from(data);
    consumePendingNotificationRoute();
  }

  /// Drops any pending notification route (for example when logged out).
  void clearPendingNotificationRoute() {
    _pendingNotificationData = null;
  }

  /// Consume pending notification route after splash animation
  void consumePendingNotificationRoute() {
    if (_pendingNotificationData == null ||
        isSplashActive ||
        _consumingPendingRoute) {
      return;
    }

    if (Go.navigatorKey.currentState != null) {
      unawaited(_navigateToPendingNotification());
      return;
    }

    // Cold start: the navigator may not exist yet. Retry after the next frame
    // instead of dropping the pending route.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_pendingNotificationData == null ||
          isSplashActive ||
          _consumingPendingRoute) {
        return;
      }
      if (Go.navigatorKey.currentState == null) return;
      unawaited(_navigateToPendingNotification());
    });
  }

  Future<void> _navigateToPendingNotification() async {
    final data = _pendingNotificationData;
    if (data == null || isSplashActive) return;
    _consumingPendingRoute = true;
    try {
      final isLoggedIn = await SessionManager.isLoggedIn();
      final userType = isLoggedIn ? await SessionManager.getUserType() : null;
      if (isSplashActive || !identical(_pendingNotificationData, data)) return;
      final route = resolveNotificationRoute(
        data: data,
        isLoggedIn: isLoggedIn,
        userType: userType,
      );
      _pendingNotificationData = null;
      if (route == null || Go.navigatorKey.currentState == null) return;
      unawaited(Go.toNamed(route));
    } finally {
      _consumingPendingRoute = false;
    }
  }
}
