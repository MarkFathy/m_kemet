import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:m_kemet/core/di/company_di.dart';
import 'package:m_kemet/core/di/job_seeker_di.dart';
import 'package:m_kemet/core/di/notifications_di.dart';
import 'package:m_kemet/core/di/service_locator.dart';
import 'package:m_kemet/core/services/cache_service.dart';
import 'package:m_kemet/core/services/session_manager.dart';
import 'package:m_kemet/features/bookmarks/presentation/saved/bloc/bookmarks_bloc.dart';
import 'package:m_kemet/features/company/presentation/requests/bloc/company_requests_bloc.dart';
import 'package:m_kemet/features/job_seeker/presentation/profile/bloc/job_seeker_profile_bloc.dart';
import 'package:m_kemet/features/notifications/presentation/notifications/bloc/notifications_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  const secureStorageChannel = MethodChannel(
    'plugins.it_nomads.com/flutter_secure_storage',
  );
  const pathProviderChannel = MethodChannel(
    'plugins.flutter.io/path_provider',
  );
  final memoryStore = <String, String>{};

  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    SharedPreferences.setMockInitialValues({});
    await CacheStorage.init(await SharedPreferences.getInstance());
  });

  setUp(() async {
    memoryStore.clear();
    await CacheStorage.deleteAll();
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
          pathProviderChannel,
          (_) async => Directory.systemTemp.path,
        );

    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(secureStorageChannel, (call) async {
          final args = call.arguments as Map<dynamic, dynamic>?;
          final key = args?['key'] as String?;
          switch (call.method) {
            case 'write':
              if (key != null) {
                memoryStore[key] = (args?['value'] as String?) ?? '';
              }
              return null;
            case 'read':
              return key != null ? memoryStore[key] : null;
            case 'delete':
              if (key != null) memoryStore.remove(key);
              return null;
            case 'deleteAll':
              memoryStore.clear();
              return null;
            default:
              return null;
          }
        });

    await sl.reset();
    SessionManager.resetAccessTokenCacheForTest();
  });

  tearDown(() async {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(secureStorageChannel, null);
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(pathProviderChannel, null);
    SessionManager.resetAccessTokenCacheForTest();
    await sl.reset();
  });

  test('saveSession stores credentials and updates cachedAccessToken', () async {
    await SessionManager.saveSession(
      token: 'tok-123',
      refreshToken: 'ref-456',
      userId: '7',
      email: 'alice@kemet.test',
      userType: 'job_seeker',
    );

    expect(SessionManager.cachedAccessToken, 'tok-123');
    expect(await SessionManager.getToken(), 'tok-123');
    expect(await SessionManager.getRefreshToken(), 'ref-456');
    expect(await SessionManager.getUserId(), '7');
    expect(await SessionManager.getEmail(), 'alice@kemet.test');
    expect(await SessionManager.getUserType(), 'job_seeker');
    expect(await SessionManager.isLoggedIn(), isTrue);
  });

  test('primeAccessTokenCache loads stored token into memory once', () async {
    memoryStore[SessionManager.accessTokenKey] = 'persisted-tok';
    expect(SessionManager.cachedAccessToken, isNull);

    await SessionManager.primeAccessTokenCache();
    expect(SessionManager.cachedAccessToken, 'persisted-tok');
    expect(await SessionManager.isLoggedIn(), isTrue);
  });

  test(
    'clearSession wipes storage/cache and does not lazily create feature BLoCs',
    () async {
      var jobSeekerCreated = false;
      var bookmarksCreated = false;
      var companyRequestsCreated = false;
      var notificationsCreated = false;

      sl
        ..registerLazySingleton<JobSeekerProfileBloc>(() {
          jobSeekerCreated = true;
          throw StateError('Should not be created during clearSession');
        })
        ..registerLazySingleton<BookmarksBloc>(() {
          bookmarksCreated = true;
          throw StateError('Should not be created during clearSession');
        })
        ..registerLazySingleton<CompanyRequestsBloc>(() {
          companyRequestsCreated = true;
          throw StateError('Should not be created during clearSession');
        })
        ..registerLazySingleton<NotificationsBloc>(() {
          notificationsCreated = true;
          throw StateError('Should not be created during clearSession');
        });

      await SessionManager.saveSession(
        token: 'tok-abc',
        refreshToken: 'ref-xyz',
        userId: '99',
        email: 'bob@kemet.test',
        userType: 'employer',
      );
      await CacheStorage.write('cached_user_profile', '{"id":"99"}');

      await SessionManager.clearSession();

      expect(SessionManager.cachedAccessToken, isNull);
      expect(await SessionManager.isLoggedIn(), isFalse);
      expect(memoryStore, isEmpty);
      expect(CacheStorage.read('cached_user_profile'), isNull);
      expect(jobSeekerCreated, isFalse);
      expect(bookmarksCreated, isFalse);
      expect(companyRequestsCreated, isFalse);
      expect(notificationsCreated, isFalse);

      // Smoke-check the guarded reset helpers directly.
      expect(resetBookmarksSessionIfActive, returnsNormally);
      expect(resetCompanyRequestsSessionIfActive, returnsNormally);
      expect(resetNotificationsSessionIfActive, returnsNormally);
      expect(resetJobSeekerProfileSessionIfActive, returnsNormally);
    },
  );
}
