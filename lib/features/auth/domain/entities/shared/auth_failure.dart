import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:m_kemet/features/user_type_selection/domain/entities/user_type/user_type.dart';

part 'auth_failure.freezed.dart';

@freezed
sealed class AuthFailure with _$AuthFailure {
  const factory AuthFailure.server({
    int? statusCode,
    String? backendMessage,
  }) = ServerAuthFailure;

  const factory AuthFailure.roleMismatch(UserType expectedUserType) =
      RoleMismatchAuthFailure;
}
