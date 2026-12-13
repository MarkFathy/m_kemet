import 'package:flutter_cache_manager/flutter_cache_manager.dart';
import 'package:m_kemet/src/core/helpers/cache_service.dart';
import 'package:m_kemet/src/core/navigation/named_routes.dart';
import 'package:m_kemet/src/core/services/service_locator/service_locator.dart';
import 'package:m_kemet/src/features/bookmarks/data/datasources/bookmarks_local_data_source.dart';
import 'package:m_kemet/src/features/bookmarks/presentation/bloc/bookmarks_bloc.dart';
import 'package:m_kemet/src/features/bookmarks/presentation/bloc/bookmarks_event.dart';
import 'package:m_kemet/src/features/company/data/datasources/candidate_local_data_source.dart';
import 'package:m_kemet/src/features/company/presentation/bloc/company_requests_bloc.dart';
import 'package:m_kemet/src/features/company/presentation/bloc/company_requests_event.dart';
import 'package:m_kemet/src/features/job_seeker/domain/usecases/get_candidate_profile_usecase.dart';
import 'package:m_kemet/src/features/notifications/presentation/bloc/notifications_bloc.dart';
import 'package:m_kemet/src/features/notifications/presentation/bloc/notifications_event.dart';

class SessionManager {
  SessionManager._();

  static const String accessTokenKey = 'access_token';
  static const String refreshTokenKey = 'refresh_token';
  static const String _kUserId = 'user_id';
  static const String _kUserEmail = 'user_email';
  static const String _kUserType = 'user_type';
  static const String _kJobSeekerProfileCompleted =
      'job_seeker_profile_completed';

  static String? _cachedAccessToken;
  static bool _accessTokenPrimed = false;

  /// In-memory access token so request interceptors do not hit secure storage
  /// (Keystore/Keychain IPC) on every HTTP call.
  static String? get cachedAccessToken => _cachedAccessToken;

  static void updateCachedAccessToken(String? token) {
    _cachedAccessToken = token;
    _accessTokenPrimed = true;
  }

  static Future<void> primeAccessTokenCache() async {
    if (_accessTokenPrimed) return;
    _cachedAccessToken = await SecureStorage.read(accessTokenKey);
    _accessTokenPrimed = true;
  }

  static Future<void> saveSession({
    required String token,
    String? refreshToken,
    String? userId,
    String? email,
    String? userType,
  }) async {
    await SecureStorage.write(accessTokenKey, token);
    updateCachedAccessToken(token);
    if (refreshToken != null && refreshToken.isNotEmpty) {
      await SecureStorage.write(refreshTokenKey, refreshToken);
    }
    if (userId != null) {
      await SecureStorage.write(_kUserId, userId);
    }
    if (email != null) {
      await SecureStorage.write(_kUserEmail, email);
    }
    if (userType != null) {
      await SecureStorage.write(_kUserType, userType);
    }
  }

  static Future<String?> getToken() async {
    if (!_accessTokenPrimed) {
      await primeAccessTokenCache();
    }
    return _cachedAccessToken;
  }

  static Future<String?> getRefreshToken() async =>
      SecureStorage.read(refreshTokenKey);

  static Future<String?> getUserId() async => SecureStorage.read(_kUserId);

  static Future<String?> getEmail() async => SecureStorage.read(_kUserEmail);

  static Future<String?> getUserType() async => SecureStorage.read(_kUserType);

  static Future<void> saveUserType(String userType) async {
    await SecureStorage.write(_kUserType, userType);
  }

  static Future<bool> isJobSeekerProfileCompleted() async {
    final status = await SecureStorage.read(_kJobSeekerProfileCompleted);
    return status == 'true';
  }

  static Future<void> setJobSeekerProfileCompleted(bool completed) async {
    await SecureStorage.write(
      _kJobSeekerProfileCompleted,
      completed ? 'true' : 'false',
    );
  }

  /// Checks backend status and returns the correct [NamedRoutes] the job seeker should land on:
  /// - Any candidate with a completed/submitted/pending/approved/rejected profile
  ///   → [NamedRoutes.jobSeekerMain] index 0 (Profile tab)
  /// - Empty/new candidate who has never filled or submitted the form
  ///   → [NamedRoutes.jobSeekerProfileSetup] (must fill form first)
  static Future<({NamedRoutes route, int? tabIndex})>
  getJobSeekerRouteDestination() async {
    try {
      final result = await sl<GetCandidateProfileUseCase>()();
      return await result.fold(
        (failure) async {
          if (failure.serverException.statusCode == 404) {
            await setJobSeekerProfileCompleted(false);
            return (route: NamedRoutes.jobSeekerProfileSetup, tabIndex: null);
          }
          final completed = await isJobSeekerProfileCompleted();
          return completed
              ? (route: NamedRoutes.jobSeekerMain, tabIndex: 0)
              : (route: NamedRoutes.jobSeekerProfileSetup, tabIndex: null);
        },
        (profile) async {
          final isSubmitted = profile.isFormSubmitted;

          if (isSubmitted) {
            await setJobSeekerProfileCompleted(true);
            // Land on Profile tab (index 0)
            return (route: NamedRoutes.jobSeekerMain, tabIndex: 0);
          } else {
            // Form has not been submitted yet! Must land on profile setup form
            await setJobSeekerProfileCompleted(false);
            return (route: NamedRoutes.jobSeekerProfileSetup, tabIndex: null);
          }
        },
      );
    } on Object catch (_) {
      final completed = await isJobSeekerProfileCompleted();
      return completed
          ? (route: NamedRoutes.jobSeekerMain, tabIndex: 0)
          : (route: NamedRoutes.jobSeekerProfileSetup, tabIndex: null);
    }
  }

  /// Checks both local cache and backend server to see if the candidate has
  /// already submitted their documents, video, or request.
  /// Returns false only for candidates that have never submitted (empty profile).
  static Future<bool> checkAndSyncJobSeekerProfileCompleted() async {
    try {
      final result = await sl<GetCandidateProfileUseCase>()();
      return await result.fold(
        (failure) async {
          if (failure.serverException.statusCode == 404) {
            await setJobSeekerProfileCompleted(false);
            return false;
          }
          return isJobSeekerProfileCompleted();
        },
        (profile) async {
          final isSubmitted = profile.isFormSubmitted;

          if (isSubmitted) {
            await setJobSeekerProfileCompleted(true);
            return true;
          }
          await setJobSeekerProfileCompleted(false);
          return false;
        },
      );
    } on Object catch (_) {
      return isJobSeekerProfileCompleted();
    }
  }

  static Future<bool> isLoggedIn() async {
    final token = await getToken();
    return token != null && token.trim().isNotEmpty;
  }

  static Future<void> clearSession() async {
    await SecureStorage.delete(accessTokenKey);
    await SecureStorage.delete(refreshTokenKey);
    await SecureStorage.delete(_kUserId);
    await SecureStorage.delete(_kUserEmail);
    await SecureStorage.delete(_kUserType);
    await SecureStorage.delete(_kJobSeekerProfileCompleted);
    updateCachedAccessToken(null);

    // Account-scoped media must not survive into the next session on this device.
    try {
      await DefaultCacheManager().emptyCache();
    } on Object catch (_) {}

    // Reset account-scoped singletons & caches to prevent cross-account leaks
    if (sl.isRegistered<BookmarksBloc>()) {
      sl<BookmarksBloc>().add(const BookmarksSessionReset());
    }
    if (sl.isRegistered<CompanyRequestsBloc>()) {
      sl<CompanyRequestsBloc>().add(const CompanyRequestsSessionReset());
    }
    if (sl.isRegistered<NotificationsBloc>()) {
      sl<NotificationsBloc>().add(const NotificationsSessionReset());
    }
    if (sl.isRegistered<BookmarksLocalDataSource>()) {
      await sl<BookmarksLocalDataSource>().clearAll();
    }
    if (sl.isRegistered<CandidateLocalDataSource>()) {
      await sl<CandidateLocalDataSource>().clearAllContactRequestCaches();
    }
  }
}
