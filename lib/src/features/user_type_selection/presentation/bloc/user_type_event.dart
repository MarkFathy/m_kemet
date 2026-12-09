import 'package:m_kemet/src/features/user_type_selection/domain/entities/user_type.dart';

sealed class UserTypeEvent {
  const UserTypeEvent();
}

class UserTypeSelected extends UserTypeEvent {
  const UserTypeSelected(this.userType);
  final UserType userType;
}

class UserTypeConfirmed extends UserTypeEvent {
  const UserTypeConfirmed();
}
