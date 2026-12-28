import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:m_kemet/features/user_type_selection/domain/entities/user_type/user_type.dart';

part 'user_type_state.freezed.dart';

@freezed
abstract class UserTypeState with _$UserTypeState {
  const factory UserTypeState({
    UserType? selectedUserType,
    @Default(false) bool isSaved,
  }) = _UserTypeState;
}
