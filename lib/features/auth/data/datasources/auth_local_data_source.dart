import 'dart:convert';

import 'package:m_kemet/core/services/cache_service.dart';
import 'package:m_kemet/core/services/session_manager.dart';
import 'package:m_kemet/features/auth/data/models/auth/user_model.dart';
import 'package:m_kemet/features/auth/domain/entities/auth/user_entity.dart';
import 'package:m_kemet/features/user_type_selection/domain/entities/user_type/user_type.dart';

abstract class AuthLocalDataSource {
  Future<void> saveAuthSession({
    required String token,
    String? refreshToken,
    UserEntity? user,
  });

  Future<String?> getAccessToken();

  Future<String?> getRefreshToken();

  Future<UserEntity?> getCachedUser();

  Future<void> clearAuthSession();
}

class AuthLocalDataSourceImpl implements AuthLocalDataSource {
  static const String _kCachedUser = 'cached_user_profile';
  static const String _kUserType = 'selected_user_type';

  @override
  Future<void> saveAuthSession({
    required String token,
    String? refreshToken,
    UserEntity? user,
  }) async {
    await SessionManager.saveSession(
      token: token,
      userId: user?.id,
      email: user?.email,
      userType: user == null
          ? null
          : (user.userType == UserType.employer ? 'employer' : 'job_seeker'),
    );

    if (refreshToken != null && refreshToken.isNotEmpty) {
      await SecureStorage.write(SessionManager.refreshTokenKey, refreshToken);
    }

    if (user != null) {
      await SecureStorage.write(
        _kCachedUser,
        jsonEncode(UserModel.fromEntity(user).toJson()),
      );
      // Remove any legacy unencrypted copy from SharedPreferences.
      await CacheStorage.delete(_kCachedUser);
      await CacheStorage.write(
        _kUserType,
        user.userType == UserType.employer ? 'employer' : 'job_seeker',
      );
    }
  }

  @override
  Future<String?> getAccessToken() async => SessionManager.getToken();

  @override
  Future<String?> getRefreshToken() async =>
      SecureStorage.read(SessionManager.refreshTokenKey);

  @override
  Future<UserEntity?> getCachedUser() async {
    final raw = await SecureStorage.read(_kCachedUser);
    if (raw != null && raw.isNotEmpty) {
      try {
        final decoded = jsonDecode(raw);
        if (decoded is Map<String, dynamic>) {
          return UserModel.fromJson(decoded).toEntity();
        }
      } on Object catch (_) {}
    }

    // One-time cleanup of any legacy unencrypted cached profile.
    if (CacheStorage.read(_kCachedUser) != null) {
      await CacheStorage.delete(_kCachedUser);
    }
    return null;
  }

  @override
  Future<void> clearAuthSession() async {
    await SessionManager.clearSession();
    await SecureStorage.delete(SessionManager.refreshTokenKey);
    await SecureStorage.delete(_kCachedUser);
    await CacheStorage.delete(_kCachedUser);
  }
}
