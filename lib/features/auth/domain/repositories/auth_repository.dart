import 'package:fpdart/fpdart.dart';
import 'package:m_kemet/core/error/failure.dart';
import 'package:m_kemet/features/auth/domain/entities/auth/auth_entity.dart';
import 'package:m_kemet/features/auth/domain/entities/auth/user_entity.dart';
import 'package:m_kemet/features/auth/domain/entities/lookups/gender_entity.dart';
import 'package:m_kemet/features/auth/domain/entities/terms/term_entity.dart';
import 'package:m_kemet/features/user_type_selection/domain/entities/user_type/user_type.dart';
import 'package:m_kemet/shared/domain/entities/country_entity.dart';

abstract class AuthRepository {
  Future<Either<Failure, AuthEntity>> registerCandidate({
    required String name,
    required String email,
    required String password,
    required String passwordConfirmation,
    required int currentCountryId,
    required String birthDate,
    required int genderId,
    String? phone,
  });

  Future<Either<Failure, AuthEntity>> registerCompany({
    required String name,
    required String email,
    required String password,
    required String passwordConfirmation,
    String? phone,
  });

  Future<Either<Failure, AuthEntity>> login({
    required String email,
    required String password,
    UserType? expectedUserType,
  });

  Future<Either<Failure, AuthEntity>> verifyOtp({
    required String email,
    required String code,
    UserType? expectedUserType,
  });

  Future<Either<Failure, String>> resendOtp({required String email});

  Future<Either<Failure, String>> forgotPassword({required String email});

  Future<Either<Failure, String>> verifyResetOtp({
    required String email,
    required String code,
  });

  Future<Either<Failure, String>> resetPassword({
    required String email,
    required String code,
    required String password,
    required String passwordConfirmation,
  });

  Future<Either<Failure, UserEntity>> getProfile();

  Future<Either<Failure, void>> logout();

  Future<Either<Failure, void>> deleteAccount();

  Future<Either<Failure, List<GenderEntity>>> fetchGenders();

  Future<Either<Failure, List<CountryEntity>>> fetchCountries();

  Future<Either<Failure, List<TermEntity>>> fetchTerms();
}
