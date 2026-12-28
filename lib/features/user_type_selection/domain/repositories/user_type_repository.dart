import 'package:fpdart/fpdart.dart';
import 'package:m_kemet/features/user_type_selection/domain/entities/shared/user_type_failure.dart';
import 'package:m_kemet/features/user_type_selection/domain/entities/user_type/user_type.dart';

abstract interface class UserTypeRepository {
  Future<Either<UserTypeFailure, void>> saveSelectedUserType(UserType userType);
  Future<Either<UserTypeFailure, UserType?>> getSelectedUserType();
}
