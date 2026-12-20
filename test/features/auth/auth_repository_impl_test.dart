import 'package:flutter_test/flutter_test.dart';
import 'package:m_kemet/src/core/error/exceptions.dart';
import 'package:m_kemet/src/features/auth/data/datasources/auth_local_data_source.dart';
import 'package:m_kemet/src/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:m_kemet/src/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:m_kemet/src/features/auth/domain/entities/auth_entity.dart';
import 'package:m_kemet/src/features/auth/domain/entities/country_entity.dart';
import 'package:m_kemet/src/features/auth/domain/entities/gender_entity.dart';
import 'package:m_kemet/src/features/auth/domain/entities/term_entity.dart';
import 'package:m_kemet/src/features/auth/domain/entities/user_entity.dart';
import 'package:m_kemet/src/features/user_type_selection/domain/entities/user_type.dart';

class _FakeAuthLocalDataSource implements AuthLocalDataSource {
  String? savedToken;
  int saveCount = 0;
  int clearCount = 0;
  final List<String> events = [];

  @override
  Future<void> saveAuthSession({
    required String token,
    String? refreshToken,
    UserEntity? user,
  }) async {
    savedToken = token;
    saveCount++;
    events.add('save:$token');
  }

  @override
  Future<String?> getAccessToken() async => savedToken;

  @override
  Future<String?> getRefreshToken() async => null;

  @override
  Future<UserEntity?> getCachedUser() async => null;

  @override
  Future<void> clearAuthSession() async {
    savedToken = null;
    clearCount++;
    events.add('clear');
  }
}

class _FakeAuthRemoteDataSource implements AuthRemoteDataSource {
  final _FakeAuthLocalDataSource local;
  bool failDelete = false;
  bool failGetProfile = false;
  UserEntity? profileUser;
  AuthEntity loginResult = const AuthEntity(
    accessToken: 'tok_123',
    refreshToken: 'ref_123',
  );
  AuthEntity registerResult = const AuthEntity(
    message: 'OTP sent',
    requiresOtp: true,
  );

  _FakeAuthRemoteDataSource(this.local);

  @override
  Future<void> deleteAccount() async {
    if (failDelete) {
      throw const ServerException(500, 'Server error', null);
    }
  }

  @override
  Future<AuthEntity> login({
    required String email,
    required String password,
  }) async => loginResult;

  @override
  Future<UserEntity> getProfile() async {
    local.events.add('getProfile:${local.savedToken}');
    if (failGetProfile) {
      throw const ServerException(500, 'Server error', null);
    }
    if (local.savedToken == null) {
      throw const UnauthorizedException(401, 'Unauthenticated', null);
    }
    return profileUser!;
  }

  @override
  Future<AuthEntity> registerCandidate({
    required String name,
    required String email,
    required String password,
    required String passwordConfirmation,
    required int currentCountryId,
    required String birthDate,
    required int genderId,
    String? phone,
  }) async => registerResult;

  @override
  Future<AuthEntity> registerCompany({
    required String name,
    required String email,
    required String password,
    required String passwordConfirmation,
    String? phone,
  }) async => registerResult;

  @override
  Future<AuthEntity> verifyOtp({required String email, required String code}) =>
      throw UnimplementedError();

  @override
  Future<String> resendOtp({required String email}) =>
      throw UnimplementedError();

  @override
  Future<String> forgotPassword({required String email}) =>
      throw UnimplementedError();

  @override
  Future<String> verifyResetOtp({
    required String email,
    required String code,
  }) => throw UnimplementedError();

  @override
  Future<String> resetPassword({
    required String email,
    required String code,
    required String password,
    required String passwordConfirmation,
  }) => throw UnimplementedError();

  @override
  Future<void> logout() async {}

  @override
  Future<AuthEntity> refreshToken({required String refreshToken}) =>
      throw UnimplementedError();

  @override
  Future<List<GenderEntity>> fetchGenders() async => const [];

  @override
  Future<List<CountryEntity>> fetchCountries() async => const [];

  @override
  Future<List<TermEntity>> fetchTerms() async => const [];
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('AuthRepositoryImpl', () {
    test(
      'deleteAccount does NOT clear local session when server fails',
      () async {
        final local = _FakeAuthLocalDataSource()..savedToken = 'tok_active';
        final remote = _FakeAuthRemoteDataSource(local)..failDelete = true;
        final repo = AuthRepositoryImpl(
          remoteDataSource: remote,
          localDataSource: local,
        );

        final result = await repo.deleteAccount();

        expect(result.isLeft(), isTrue);
        expect(local.clearCount, 0);
        expect(local.savedToken, 'tok_active');
      },
    );

    test('deleteAccount clears local session when server succeeds', () async {
      final local = _FakeAuthLocalDataSource()..savedToken = 'tok_active';
      final remote = _FakeAuthRemoteDataSource(local)..failDelete = false;
      final repo = AuthRepositoryImpl(
        remoteDataSource: remote,
        localDataSource: local,
      );

      final result = await repo.deleteAccount();

      expect(result.isRight(), isTrue);
      expect(local.clearCount, 1);
      expect(local.savedToken, isNull);
    });

    test(
      'login saves token before fallback getProfile and clears on role mismatch',
      () async {
        final local = _FakeAuthLocalDataSource();
        final remote = _FakeAuthRemoteDataSource(local)
          ..profileUser = const UserEntity(
            id: '1',
            name: 'Acme',
            email: 'acme@example.com',
            userType: UserType.employer,
          );
        final repo = AuthRepositoryImpl(
          remoteDataSource: remote,
          localDataSource: local,
        );

        final result = await repo.login(
          email: 'acme@example.com',
          password: 'Password123#',
          expectedUserType: UserType.jobSeeker,
        );

        expect(result.isLeft(), isTrue);
        result.fold(
          (l) => expect(
            l.serverException.responseData?['local_role_mismatch'],
            isTrue,
          ),
          (_) => fail('expected Left'),
        );
        expect(local.events.first, 'save:tok_123');
        expect(local.events, contains('getProfile:tok_123'));
        expect(local.events.last, 'clear');
        expect(local.savedToken, isNull);
      },
    );

    test(
      'registerCandidate requiring OTP does NOT persist auth session',
      () async {
        final local = _FakeAuthLocalDataSource();
        final remote = _FakeAuthRemoteDataSource(local);
        final repo = AuthRepositoryImpl(
          remoteDataSource: remote,
          localDataSource: local,
        );

        final result = await repo.registerCandidate(
          name: 'Ahmed',
          email: 'ahmed@example.com',
          phone: '0501234567',
          password: 'Password123#',
          passwordConfirmation: 'Password123#',
          currentCountryId: 1,
          birthDate: '1996-05-15',
          genderId: 1,
        );

        expect(result.isRight(), isTrue);
        expect(local.saveCount, 0);
        expect(local.savedToken, isNull);
      },
    );

    test(
      'login returning 200 without token returns requiresOtp=true without saving session',
      () async {
        final local = _FakeAuthLocalDataSource();
        final remote = _FakeAuthRemoteDataSource(local)
          ..loginResult = const AuthEntity(message: 'Please verify email');
        final repo = AuthRepositoryImpl(
          remoteDataSource: remote,
          localDataSource: local,
        );

        final result = await repo.login(
          email: 'unverified@example.com',
          password: 'Password123#',
          expectedUserType: UserType.jobSeeker,
        );

        expect(result.isRight(), isTrue);
        result.fold(
          (_) => fail('expected Right'),
          (entity) => expect(entity.requiresOtp, isTrue),
        );
        expect(local.saveCount, 0);
      },
    );

    test(
      'login returns requiresOtp=true and does NOT save session when user.isVerified is false',
      () async {
        final local = _FakeAuthLocalDataSource();
        final remote = _FakeAuthRemoteDataSource(local)
          ..loginResult = const AuthEntity(
            accessToken: 'tok_unverified',
            user: UserEntity(
              id: '9',
              name: 'Unverified',
              email: 'u@example.com',
              userType: UserType.jobSeeker,
            ),
          );
        final repo = AuthRepositoryImpl(
          remoteDataSource: remote,
          localDataSource: local,
        );

        final result = await repo.login(
          email: 'u@example.com',
          password: 'Password123#',
          expectedUserType: UserType.jobSeeker,
        );

        expect(result.isRight(), isTrue);
        result.fold(
          (_) => fail('expected Right'),
          (entity) => expect(entity.requiresOtp, isTrue),
        );
        expect(local.saveCount, 0);
        expect(local.savedToken, isNull);
      },
    );

    test(
      'login clears session and returns Left when user is null, getProfile fails, and expectedUserType is set',
      () async {
        final local = _FakeAuthLocalDataSource();
        final remote = _FakeAuthRemoteDataSource(local)
          ..failGetProfile = true
          ..loginResult = const AuthEntity(
            accessToken: 'tok_no_user',
            refreshToken: 'ref_no_user',
          );
        final repo = AuthRepositoryImpl(
          remoteDataSource: remote,
          localDataSource: local,
        );

        final result = await repo.login(
          email: 'company@example.com',
          password: 'Password123#',
          expectedUserType: UserType.employer,
        );

        expect(result.isLeft(), isTrue);
        expect(local.clearCount, 1);
        expect(local.savedToken, isNull);
      },
    );
  });
}
