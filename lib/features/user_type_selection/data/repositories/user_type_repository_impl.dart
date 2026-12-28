import 'package:fpdart/fpdart.dart';
import 'package:m_kemet/features/user_type_selection/data/datasources/user_type_local_data_source.dart';
import 'package:m_kemet/features/user_type_selection/domain/entities/shared/user_type_failure.dart';
import 'package:m_kemet/features/user_type_selection/domain/entities/user_type/user_type.dart';
import 'package:m_kemet/features/user_type_selection/domain/repositories/user_type_repository.dart';

final class UserTypeRepositoryImpl implements UserTypeRepository {
  final UserTypeLocalDataSource localDataSource;

  UserTypeRepositoryImpl(this.localDataSource);

  @override
  Future<Either<UserTypeFailure, void>> saveSelectedUserType(
    UserType userType,
  ) async {
    try {
      await localDataSource.saveUserType(userType);
      return const Right(null);
    } on Object {
      return const Left(UserTypeFailure.storage());
    }
  }

  @override
  Future<Either<UserTypeFailure, UserType?>> getSelectedUserType() async {
    try {
      final result = await localDataSource.getUserType();
      return Right(result);
    } on Object {
      return const Left(UserTypeFailure.storage());
    }
  }
}
