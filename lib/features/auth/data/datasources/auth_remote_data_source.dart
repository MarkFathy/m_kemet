import 'package:dio/dio.dart';
import 'package:m_kemet/core/error/exceptions.dart';
import 'package:m_kemet/core/network/api_endpoints.dart';
import 'package:m_kemet/core/network/dio_client.dart';
import 'package:m_kemet/features/auth/data/models/auth/auth_response_model.dart';
import 'package:m_kemet/features/auth/data/models/auth/user_model.dart';
import 'package:m_kemet/features/auth/data/models/lookups/gender_model.dart';
import 'package:m_kemet/features/auth/data/models/terms/term_model.dart';
import 'package:m_kemet/features/auth/domain/entities/auth/auth_entity.dart';
import 'package:m_kemet/features/auth/domain/entities/auth/user_entity.dart';
import 'package:m_kemet/features/auth/domain/entities/lookups/gender_entity.dart';
import 'package:m_kemet/features/auth/domain/entities/terms/term_entity.dart';
import 'package:m_kemet/shared/data/models/country_model.dart';
import 'package:m_kemet/shared/domain/entities/country_entity.dart';

abstract class AuthRemoteDataSource {
  Future<AuthEntity> registerCandidate({
    required String name,
    required String email,
    required String password,
    required String passwordConfirmation,
    required int currentCountryId,
    required String birthDate,
    required int genderId,
    String? phone,
  });

  Future<AuthEntity> registerCompany({
    required String name,
    required String email,
    required String password,
    required String passwordConfirmation,
    String? phone,
  });

  Future<AuthEntity> login({required String email, required String password});

  Future<AuthEntity> verifyOtp({required String email, required String code});

  Future<String> resendOtp({required String email});

  Future<String> forgotPassword({required String email});

  Future<String> verifyResetOtp({required String email, required String code});

  Future<String> resetPassword({
    required String email,
    required String code,
    required String password,
    required String passwordConfirmation,
  });

  Future<UserEntity> getProfile();

  Future<void> logout();

  Future<void> deleteAccount();

  Future<AuthEntity> refreshToken({required String refreshToken});

  Future<List<GenderEntity>> fetchGenders();

  Future<List<CountryEntity>> fetchCountries();

  Future<List<TermEntity>> fetchTerms();
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final DioClient _dioClient;

  AuthRemoteDataSourceImpl(this._dioClient);

  String _normalizeEmail(String email) => email.trim().toLowerCase();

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
  }) async {
    final data = <String, dynamic>{
      'name': name,
      'email': _normalizeEmail(email),
      'password': password,
      'password_confirmation': passwordConfirmation,
      'current_country_id': currentCountryId,
      'birth_date': birthDate,
      'gender_id': genderId,
    };
    final trimmedPhone = phone?.trim();
    if (trimmedPhone != null && trimmedPhone.isNotEmpty) {
      data['phone'] = trimmedPhone;
    }

    final response = await _dioClient.dio.post<dynamic>(
      ApiEndpoints.registerCandidate,
      data: data,
    );

    if (response.data is Map<String, dynamic>) {
      return AuthResponseModel.fromJson(
        response.data as Map<String, dynamic>,
      ).toEntity();
    }
    throw const ServerException(500, 'Invalid response from server', null);
  }

  @override
  Future<AuthEntity> registerCompany({
    required String name,
    required String email,
    required String password,
    required String passwordConfirmation,
    String? phone,
  }) async {
    final data = <String, dynamic>{
      'company_name': name,
      'name': name,
      'email': _normalizeEmail(email),
      'password': password,
      'password_confirmation': passwordConfirmation,
    };
    final trimmedPhone = phone?.trim();
    if (trimmedPhone != null && trimmedPhone.isNotEmpty) {
      data['phone'] = trimmedPhone;
    }

    final response = await _dioClient.dio.post<dynamic>(
      ApiEndpoints.registerCompany,
      data: data,
    );

    if (response.data is Map<String, dynamic>) {
      return AuthResponseModel.fromJson(
        response.data as Map<String, dynamic>,
      ).toEntity();
    }
    throw const ServerException(500, 'Invalid response from server', null);
  }

  @override
  Future<AuthEntity> login({
    required String email,
    required String password,
  }) async {
    final normalizedEmail = _normalizeEmail(email);
    final response = await _dioClient.dio.post<dynamic>(
      ApiEndpoints.login,
      data: {
        'email': normalizedEmail,
        'login': normalizedEmail,
        'password': password,
      },
    );

    if (response.data is Map<String, dynamic>) {
      return AuthResponseModel.fromJson(
        response.data as Map<String, dynamic>,
      ).toEntity();
    }
    throw const ServerException(500, 'Invalid response from server', null);
  }

  @override
  Future<AuthEntity> verifyOtp({
    required String email,
    required String code,
  }) async {
    final response = await _dioClient.dio.post<dynamic>(
      ApiEndpoints.verifyOtp,
      data: {'email': _normalizeEmail(email), 'code': code.trim()},
    );

    if (response.data is Map<String, dynamic>) {
      return AuthResponseModel.fromJson(
        response.data as Map<String, dynamic>,
      ).toEntity();
    }
    throw const ServerException(500, 'Invalid response from server', null);
  }

  @override
  Future<String> resendOtp({required String email}) async {
    final response = await _dioClient.dio.post<dynamic>(
      ApiEndpoints.resendOtp,
      data: {'email': _normalizeEmail(email)},
    );

    final body = response.data;
    if (body is Map<String, dynamic>) {
      return body['message']?.toString() ?? 'OTP resent successfully';
    }
    return 'OTP resent successfully';
  }

  @override
  Future<String> forgotPassword({required String email}) async {
    final response = await _dioClient.dio.post<dynamic>(
      ApiEndpoints.forgotPassword,
      data: {'email': _normalizeEmail(email)},
    );

    final body = response.data;
    if (body is Map<String, dynamic>) {
      return body['message']?.toString() ?? 'Reset code sent to email';
    }
    return 'Reset code sent to email';
  }

  @override
  Future<String> verifyResetOtp({
    required String email,
    required String code,
  }) async {
    final response = await _dioClient.dio.post<dynamic>(
      ApiEndpoints.verifyResetOtp,
      data: {'email': _normalizeEmail(email), 'code': code.trim()},
    );

    final body = response.data;
    if (body is Map<String, dynamic>) {
      return body['message']?.toString() ?? 'Code verified successfully';
    }
    return 'Code verified successfully';
  }

  @override
  Future<String> resetPassword({
    required String email,
    required String code,
    required String password,
    required String passwordConfirmation,
  }) async {
    final response = await _dioClient.dio.post<dynamic>(
      ApiEndpoints.resetPassword,
      data: {
        'email': _normalizeEmail(email),
        'code': code.trim(),
        'password': password,
        'password_confirmation': passwordConfirmation,
      },
    );

    final body = response.data;
    if (body is Map<String, dynamic>) {
      return body['message']?.toString() ?? 'Password reset successfully';
    }
    return 'Password reset successfully';
  }

  @override
  Future<UserEntity> getProfile() async {
    final response = await _dioClient.dio.get<dynamic>(ApiEndpoints.profile);

    if (response.data is Map<String, dynamic>) {
      final map = response.data as Map<String, dynamic>;
      final data = map['data'];
      final Map<String, dynamic> userMap;
      if (data is Map<String, dynamic>) {
        if (data['user'] is Map<String, dynamic>) {
          userMap = data['user'] as Map<String, dynamic>;
        } else {
          userMap = data;
        }
      } else if (map['user'] is Map<String, dynamic>) {
        userMap = map['user'] as Map<String, dynamic>;
      } else {
        userMap = map;
      }
      return UserModel.fromJson(userMap).toEntity();
    }
    throw const ServerException(500, 'Invalid response from server', null);
  }

  @override
  Future<void> logout() async {
    await _dioClient.dio.post<dynamic>(ApiEndpoints.logout);
  }

  @override
  Future<void> deleteAccount() async {
    try {
      await _dioClient.dio.post<dynamic>(ApiEndpoints.deleteAccount);
    } on DioException catch (e) {
      if (e.response?.statusCode == 405) {
        await _dioClient.dio.delete<dynamic>(ApiEndpoints.deleteAccount);
      } else {
        rethrow;
      }
    }
  }

  @override
  Future<AuthEntity> refreshToken({required String refreshToken}) async {
    final response = await _dioClient.dio.post<dynamic>(
      ApiEndpoints.refreshToken,
      data: {'refresh_token': refreshToken},
    );

    if (response.data is Map<String, dynamic>) {
      return AuthResponseModel.fromJson(
        response.data as Map<String, dynamic>,
      ).toEntity();
    }
    throw const ServerException(500, 'Invalid response from server', null);
  }

  @override
  Future<List<GenderEntity>> fetchGenders() async {
    final response = await _dioClient.dio.get<dynamic>(ApiEndpoints.genders);

    if (response.data is Map<String, dynamic>) {
      final data = response.data as Map<String, dynamic>;
      final list = data['data'] as List<dynamic>? ?? [];
      return list
          .whereType<Map<String, dynamic>>()
          .map((item) => GenderModel.fromJson(item).toEntity())
          .toList();
    }
    throw const ServerException(500, 'Invalid genders response', null);
  }

  @override
  Future<List<CountryEntity>> fetchCountries() async {
    final response = await _dioClient.dio.get<dynamic>(ApiEndpoints.countries);

    if (response.data is Map<String, dynamic>) {
      final data = response.data as Map<String, dynamic>;
      final list = data['data'] as List<dynamic>? ?? [];
      return list
          .whereType<Map<String, dynamic>>()
          .map(CountryModel.fromJson)
          .toList();
    }
    throw const ServerException(500, 'Invalid countries response', null);
  }

  @override
  Future<List<TermEntity>> fetchTerms() async {
    final response = await _dioClient.dio.get<dynamic>(ApiEndpoints.terms);

    if (response.data is Map<String, dynamic>) {
      final data = response.data as Map<String, dynamic>;
      final list = data['data'] as List<dynamic>? ?? [];
      return list
          .whereType<Map<String, dynamic>>()
          .map((item) => TermModel.fromJson(item).toEntity())
          .toList();
    }
    throw const ServerException(500, 'Invalid terms response', null);
  }
}
