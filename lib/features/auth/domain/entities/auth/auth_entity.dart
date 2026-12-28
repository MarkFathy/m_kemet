import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:m_kemet/features/auth/domain/entities/auth/user_entity.dart';

part 'auth_entity.freezed.dart';

@freezed
abstract class AuthEntity with _$AuthEntity {
  const factory AuthEntity({
    String? accessToken,
    String? refreshToken,
    String? tokenType,
    UserEntity? user,
    String? message,
    @Default(false) bool requiresOtp,
  }) = _AuthEntity;
}
