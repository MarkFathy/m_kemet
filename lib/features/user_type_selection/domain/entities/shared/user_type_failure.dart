import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_type_failure.freezed.dart';

@freezed
sealed class UserTypeFailure with _$UserTypeFailure {
  const factory UserTypeFailure.storage({String? message}) =
      StorageUserTypeFailure;
}
