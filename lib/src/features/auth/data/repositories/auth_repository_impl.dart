import 'package:fpdart/fpdart.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:m_kemet/src/core/error/exceptions.dart';
import 'package:m_kemet/src/core/error/failure.dart';
import 'package:m_kemet/src/core/navigation/navigator.dart';
import 'package:m_kemet/src/core/network/api_call_helper.dart';
import 'package:m_kemet/src/features/auth/data/datasources/auth_local_data_source.dart';
import 'package:m_kemet/src/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:m_kemet/src/features/auth/domain/entities/auth_entity.dart';
import 'package:m_kemet/src/features/auth/domain/entities/country_entity.dart';
import 'package:m_kemet/src/features/auth/domain/entities/gender_entity.dart';
import 'package:m_kemet/src/features/auth/domain/entities/term_entity.dart';
import 'package:m_kemet/src/features/auth/domain/entities/user_entity.dart';
import 'package:m_kemet/src/features/auth/domain/repositories/auth_repository.dart';
import 'package:m_kemet/src/features/user_type_selection/domain/entities/user_type.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;
  final AuthLocalDataSource localDataSource;

  AuthRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
  });

  @override
  Future<Either<Failure, AuthEntity>> registerCandidate({
    required String name,
    required String email,
    required String password,
    required String passwordConfirmation,
    required int currentCountryId,
    required String birthDate,
    required int genderId,
    String? phone,
  }) => safeApiCall(() async {
    final result = await remoteDataSource.registerCandidate(
      name: name,
      email: email,
      phone: phone,
      password: password,
      passwordConfirmation: passwordConfirmation,
      currentCountryId: currentCountryId,
      birthDate: birthDate,
      genderId: genderId,
    );

    final hasVerifiedToken =
        !result.requiresOtp &&
        result.accessToken != null &&
        result.accessToken!.isNotEmpty &&
        result.user?.isVerified != false;
    if (hasVerifiedToken) {
      await localDataSource.saveAuthSession(
        token: result.accessToken!,
        refreshToken: result.refreshToken,
        user: result.user,
      );
    }

    return result;
  });

  @override
  Future<Either<Failure, AuthEntity>> registerCompany({
    required String name,
    required String email,
    required String password,
    required String passwordConfirmation,
    String? phone,
  }) => safeApiCall(() async {
    final result = await remoteDataSource.registerCompany(
      name: name,
      email: email,
      phone: phone,
      password: password,
      passwordConfirmation: passwordConfirmation,
    );

    final hasVerifiedToken =
        !result.requiresOtp &&
        result.accessToken != null &&
        result.accessToken!.isNotEmpty &&
        result.user?.isVerified != false;
    if (hasVerifiedToken) {
      await localDataSource.saveAuthSession(
        token: result.accessToken!,
        refreshToken: result.refreshToken,
        user: result.user,
      );
    }

    return result;
  });

  String _getMismatchErrorMessage(UserType expectedUserType) {
    final isLookingForJobSeeker = expectedUserType == UserType.jobSeeker;
    final context = Go.navigatorKey.currentContext;
    if (context != null) {
      final s = S.maybeOf(context);
      if (s != null) {
        return isLookingForJobSeeker
            ? s.userTypeMismatchCompanyError
            : s.userTypeMismatchCandidateError;
      }
    }
    return isLookingForJobSeeker
        ? 'هذا الحساب مسجل كشركة، يرجى تسجيل الدخول من بوابة أصحاب الأعمال والشركات.'
        : 'هذا الحساب مسجل كباحث عن عمل، يرجى تسجيل الدخول من بوابة الباحثين عن عمل.';
  }

  /// Completes login/OTP verification by saving the token before any fallback
  /// `getProfile()` call, then verifying [expectedUserType] (clearing the
  /// session on mismatch).
  Future<Either<Failure, AuthEntity>> _completeAuthWithRoleCheck({
    required Future<AuthEntity> Function() authCall,
    required UserType? expectedUserType,
    required String fallbackMessage,
  }) async {
    final rawResult = await safeApiCall(
      authCall,
      fallbackMessage: fallbackMessage,
    );

    return rawResult.fold(Left.new, (result) async {
      var user = result.user;
      final hasToken =
          result.accessToken != null && result.accessToken!.isNotEmpty;

      // If the backend responded 200 without a token, flagged OTP required,
      // or returned an unverified user, do NOT persist a session; let the
      // presentation layer drive OTP verification.
      if (result.requiresOtp || !hasToken || result.user?.isVerified == false) {
        return Right(result.copyWith(requiresOtp: true));
      }

      // Save token first so any fallback getProfile() call is authenticated.
      await localDataSource.saveAuthSession(
        token: result.accessToken!,
        refreshToken: result.refreshToken,
        user: user,
      );

      if (user == null) {
        try {
          user = await remoteDataSource.getProfile();
          await localDataSource.saveAuthSession(
            token: result.accessToken!,
            refreshToken: result.refreshToken,
            user: user,
          );
        } on Object catch (_) {}
      }

      if (expectedUserType != null && user == null) {
        await localDataSource.clearAuthSession();
        return Left(
          ServerFailure(
            ServerException(
              403,
              _getMismatchErrorMessage(expectedUserType),
              null,
              responseData: const {'local_role_mismatch': true},
            ),
          ),
        );
      }

      if (expectedUserType != null &&
          user != null &&
          user.userType != expectedUserType) {
        await localDataSource.clearAuthSession();
        return Left(
          ServerFailure(
            ServerException(
              403,
              _getMismatchErrorMessage(expectedUserType),
              null,
              responseData: const {'local_role_mismatch': true},
            ),
          ),
        );
      }

      return Right(
        AuthEntity(
          accessToken: result.accessToken,
          refreshToken: result.refreshToken,
          tokenType: result.tokenType,
          user: user ?? result.user,
          message: result.message,
          requiresOtp: result.requiresOtp,
        ),
      );
    });
  }

  @override
  Future<Either<Failure, AuthEntity>> login({
    required String email,
    required String password,
    UserType? expectedUserType,
  }) => _completeAuthWithRoleCheck(
    authCall: () => remoteDataSource.login(email: email, password: password),
    expectedUserType: expectedUserType,
    fallbackMessage: 'Login failed',
  );

  @override
  Future<Either<Failure, AuthEntity>> verifyOtp({
    required String email,
    required String code,
    UserType? expectedUserType,
  }) => _completeAuthWithRoleCheck(
    authCall: () => remoteDataSource.verifyOtp(email: email, code: code),
    expectedUserType: expectedUserType,
    fallbackMessage: 'Verification failed',
  );

  @override
  Future<Either<Failure, String>> resendOtp({required String email}) =>
      safeApiCall(
        () => remoteDataSource.resendOtp(email: email),
        fallbackMessage: 'Failed to resend code',
      );

  @override
  Future<Either<Failure, String>> forgotPassword({required String email}) =>
      safeApiCall(
        () => remoteDataSource.forgotPassword(email: email),
        fallbackMessage: 'Failed to request reset',
      );

  @override
  Future<Either<Failure, String>> verifyResetOtp({
    required String email,
    required String code,
  }) => safeApiCall(
    () => remoteDataSource.verifyResetOtp(email: email, code: code),
    fallbackMessage: 'Invalid code',
  );

  @override
  Future<Either<Failure, String>> resetPassword({
    required String email,
    required String code,
    required String password,
    required String passwordConfirmation,
  }) => safeApiCall(
    () => remoteDataSource.resetPassword(
      email: email,
      code: code,
      password: password,
      passwordConfirmation: passwordConfirmation,
    ),
    fallbackMessage: 'Password reset failed',
  );

  @override
  Future<Either<Failure, UserEntity>> getProfile() => safeApiCall(
    remoteDataSource.getProfile,
    fallbackMessage: 'Failed to get profile',
  );

  @override
  Future<Either<Failure, void>> logout() async {
    try {
      await remoteDataSource.logout();
      await localDataSource.clearAuthSession();
      return const Right(null);
    } on ServerException catch (e) {
      await localDataSource.clearAuthSession();
      return Left(ServerFailure(e));
    } on Object catch (_) {
      await localDataSource.clearAuthSession();
      return const Right(null);
    }
  }

  @override
  Future<Either<Failure, void>> deleteAccount() => safeApiCall(() async {
    await remoteDataSource.deleteAccount();
    await localDataSource.clearAuthSession();
  }, fallbackMessage: 'Delete account failed');

  @override
  Future<Either<Failure, List<GenderEntity>>> fetchGenders() => safeApiCall(
    remoteDataSource.fetchGenders,
    fallbackMessage: 'Failed to fetch genders',
  );

  @override
  Future<Either<Failure, List<CountryEntity>>> fetchCountries() => safeApiCall(
    remoteDataSource.fetchCountries,
    fallbackMessage: 'Failed to fetch countries',
  );

  @override
  Future<Either<Failure, List<TermEntity>>> fetchTerms() => safeApiCall(
    remoteDataSource.fetchTerms,
    fallbackMessage: 'Failed to fetch terms',
  );
}
