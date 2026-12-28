import 'package:fpdart/fpdart.dart';
import 'package:m_kemet/features/user_type_selection/domain/entities/shared/user_type_failure.dart';
import 'package:m_kemet/features/user_type_selection/domain/entities/user_type/user_type.dart';
import 'package:m_kemet/features/user_type_selection/domain/repositories/user_type_repository.dart';

class SaveUserTypeUseCase {
  final UserTypeRepository repository;

  const SaveUserTypeUseCase(this.repository);

  Future<Either<UserTypeFailure, void>> call(UserType params) =>
      repository.saveSelectedUserType(params);
}
