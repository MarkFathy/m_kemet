import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:m_kemet/features/user_type_selection/domain/entities/user_type/user_type.dart';

part 'user_type_event.freezed.dart';

@freezed
sealed class UserTypeEvent with _$UserTypeEvent {
  const factory UserTypeEvent.selected(UserType userType) = UserTypeSelected;
  const factory UserTypeEvent.confirmed() = UserTypeConfirmed;
}
