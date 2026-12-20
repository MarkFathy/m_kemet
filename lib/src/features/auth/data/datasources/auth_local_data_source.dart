import 'package:m_kemet/src/core/services/session_manager.dart';
import 'package:m_kemet/src/core/storage/cache_service.dart';
import 'package:m_kemet/src/features/auth/data/models/user_model.dart';
import 'package:m_kemet/src/features/auth/domain/entities/user_entity.dart';
import 'package:m_kemet/src/features/user_type_selection/domain/entities/user_type.dart';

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
      await CacheStorage.write(_kCachedUser, user.toJson());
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
    final data = CacheStorage.read(
      _kCachedUser,
      isDecoded: true,
    ) as Map<String, dynamic>?;
    if (data != null) {
      return UserModel.fromJson(data);
    }
    return null;
  }

  @override
  Future<void> clearAuthSession() async {
    await SessionManager.clearSession();
    await SecureStorage.delete(SessionManager.refreshTokenKey);
    await CacheStorage.delete(_kCachedUser);
  }
}
