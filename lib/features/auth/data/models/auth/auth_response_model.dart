import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:m_kemet/features/auth/data/models/auth/user_model.dart';
import 'package:m_kemet/features/auth/domain/entities/auth/auth_entity.dart';

part 'auth_response_model.freezed.dart';

@Freezed(toJson: false, fromJson: false)
abstract class AuthResponseModel with _$AuthResponseModel {
  const AuthResponseModel._();

  const factory AuthResponseModel({
    String? accessToken,
    String? refreshToken,
    @Default('Bearer') String tokenType,
    UserModel? user,
    String? message,
    @Default(false) bool requiresOtp,
  }) = _AuthResponseModel;

  factory AuthResponseModel.fromJson(Map<String, dynamic> json) {
    final data = json['data'] is Map<String, dynamic>
        ? json['data'] as Map<String, dynamic>
        : json;

    final token =
        data['auth_token']?.toString() ??
        data['token']?.toString() ??
        data['access_token']?.toString() ??
        json['auth_token']?.toString() ??
        json['token']?.toString() ??
        json['access_token']?.toString();

    final refreshToken =
        data['refresh_token']?.toString() ?? json['refresh_token']?.toString();

    final tokenType =
        data['token_type']?.toString() ??
        json['token_type']?.toString() ??
        'Bearer';

    final message = json['message']?.toString() ?? data['message']?.toString();

    UserModel? user;
    if (data['user'] is Map<String, dynamic>) {
      user = UserModel.fromJson(data['user'] as Map<String, dynamic>);
    } else if (json['user'] is Map<String, dynamic>) {
      user = UserModel.fromJson(json['user'] as Map<String, dynamic>);
    } else if (data['candidate'] is Map<String, dynamic>) {
      user = UserModel.fromJson(data['candidate'] as Map<String, dynamic>);
    } else if (data['company'] is Map<String, dynamic>) {
      user = UserModel.fromJson(data['company'] as Map<String, dynamic>);
    } else if (data.containsKey('user_type') ||
        data.containsKey('role') ||
        data.containsKey('company_name') ||
        (data.containsKey('email') && data.containsKey('name'))) {
      user = UserModel.fromJson(data);
    } else if (json.containsKey('user_type') ||
        json.containsKey('role') ||
        json.containsKey('company_name') ||
        (json.containsKey('email') && json.containsKey('name'))) {
      user = UserModel.fromJson(json);
    }

    final requiresOtp = _parseRequiresOtp(json, data, user);

    return AuthResponseModel(
      accessToken: token,
      refreshToken: refreshToken,
      tokenType: tokenType,
      user: user,
      message: message,
      requiresOtp: requiresOtp,
    );
  }

  factory AuthResponseModel.fromEntity(AuthEntity entity) => AuthResponseModel(
    accessToken: entity.accessToken,
    refreshToken: entity.refreshToken,
    tokenType: entity.tokenType ?? 'Bearer',
    user: entity.user != null ? UserModel.fromEntity(entity.user!) : null,
    message: entity.message,
    requiresOtp: entity.requiresOtp,
  );

  AuthEntity toEntity() => AuthEntity(
    accessToken: accessToken,
    refreshToken: refreshToken,
    tokenType: tokenType,
    user: user?.toEntity(),
    message: message,
    requiresOtp: requiresOtp,
  );

  Map<String, dynamic> toJson() => {
    'auth_token': accessToken,
    'access_token': accessToken,
    'refresh_token': refreshToken,
    'token_type': tokenType,
    'user': user?.toJson(),
    'message': message,
    'requires_otp': requiresOtp,
  };

  static bool _parseRequiresOtp(
    Map<String, dynamic> root,
    Map<String, dynamic> data,
    UserModel? user,
  ) {
    bool isTruthy(dynamic value) {
      if (value is bool) return value;
      if (value is num) return value == 1;
      final s = value?.toString().trim().toLowerCase();
      return s == 'true' || s == '1';
    }

    bool isFalsyExplicit(dynamic value) {
      if (value is bool) return !value;
      if (value is num) return value == 0;
      final s = value?.toString().trim().toLowerCase();
      return s == 'false' || s == '0';
    }

    final nestedUser = data['user'] is Map
        ? Map<String, dynamic>.from(data['user'] as Map)
        : (root['user'] is Map
              ? Map<String, dynamic>.from(root['user'] as Map)
              : null);

    for (final source in [data, root, nestedUser]) {
      if (source == null) continue;
      if (isTruthy(source['requires_otp']) ||
          isTruthy(source['requires_verification']) ||
          isTruthy(source['otp_required']) ||
          isTruthy(source['needs_verification'])) {
        return true;
      }
      if (isFalsyExplicit(source['email_verified']) ||
          isFalsyExplicit(source['is_verified']) ||
          isFalsyExplicit(source['verified'])) {
        return true;
      }
      if (source.containsKey('email_verified_at') &&
          source['email_verified_at'] == null) {
        return true;
      }
    }

    if (user != null &&
        !user.isVerified &&
        (root['auth_token'] == null &&
            data['auth_token'] == null &&
            root['token'] == null &&
            data['token'] == null &&
            root['access_token'] == null &&
            data['access_token'] == null)) {
      return true;
    }

    return false;
  }
}
