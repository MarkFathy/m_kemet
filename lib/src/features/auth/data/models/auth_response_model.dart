import 'package:m_kemet/src/features/auth/data/models/user_model.dart';
import 'package:m_kemet/src/features/auth/domain/entities/auth_entity.dart';
import 'package:m_kemet/src/features/auth/domain/entities/user_entity.dart';

abstract final class AuthResponseModel {
  static AuthEntity fromJson(Map<String, dynamic> json) {
    // Nested data extraction if response is wrapped in 'data'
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

    UserEntity? user;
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

    return AuthEntity(
      accessToken: token,
      refreshToken: refreshToken,
      tokenType: tokenType,
      user: user,
      message: message,
      requiresOtp: requiresOtp,
    );
  }

  static bool _parseRequiresOtp(
    Map<String, dynamic> root,
    Map<String, dynamic> data,
    UserEntity? user,
  ) {
    bool isTruthy(dynamic value) =>
        value == true ||
        value == 1 ||
        value?.toString().toLowerCase() == 'true';
    bool isFalsyExplicit(dynamic value) =>
        value == false ||
        value == 0 ||
        value?.toString().toLowerCase() == 'false';

    for (final source in [data, root]) {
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

extension AuthResponseModelJson on AuthEntity {
  Map<String, dynamic> toJson() => {
    'auth_token': accessToken,
    'access_token': accessToken,
    'refresh_token': refreshToken,
    'token_type': tokenType,
    'user': user?.toJson(),
    'message': message,
    'requires_otp': requiresOtp,
  };
}
