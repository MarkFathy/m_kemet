import 'package:dio/dio.dart';
import 'package:m_kemet/src/core/error/exceptions.dart';
import 'package:m_kemet/src/core/network/api_endpoints.dart';
import 'package:m_kemet/src/core/network/dio_client.dart';
import 'package:m_kemet/src/features/auth/data/models/auth_response_model.dart';
import 'package:m_kemet/src/features/auth/data/models/country_model.dart';
import 'package:m_kemet/src/features/auth/data/models/gender_model.dart';
import 'package:m_kemet/src/features/auth/data/models/term_model.dart';
import 'package:m_kemet/src/features/auth/data/models/user_model.dart';
import 'package:m_kemet/src/features/auth/domain/entities/auth_entity.dart';
import 'package:m_kemet/src/features/auth/domain/entities/country_entity.dart';
import 'package:m_kemet/src/features/auth/domain/entities/gender_entity.dart';
import 'package:m_kemet/src/features/auth/domain/entities/term_entity.dart';
import 'package:m_kemet/src/features/auth/domain/entities/user_entity.dart';

abstract class AuthRemoteDataSource {
  Future<AuthEntity> registerCandidate({
    required String name,
    required String phone,
    required String password,
    required String passwordConfirmation,
    required int currentCountryId,
    required String birthDate,
    required int genderId,
    /* Email optional */
    String? email,
  });

  Future<AuthEntity> registerCompany({
    required String name,
    required String phone,
    required String password,
    required String passwordConfirmation,
    /* Email optional */
    String? email,
  });

  Future<AuthEntity> login({
    /* required String email, */
    required String phone,
    required String password,
  });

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

  @override
  Future<AuthEntity> registerCandidate({
    required String name,
    required String phone,
    required String password,
    required String passwordConfirmation,
    required int currentCountryId,
    required String birthDate,
    required int genderId,
    /* Email optional */
    String? email,
  }) async {
    final data = <String, dynamic>{
      'name': name,
      'phone': phone,
      'password': password,
      'password_confirmation': passwordConfirmation,
      'current_country_id': currentCountryId,
      'birth_date': birthDate,
      'gender_id': genderId,
    };
    if (email != null && email.isNotEmpty) {
      data['email'] = email;
    }

    final response = await _dioClient.dio.post<dynamic>(
      ApiEndpoints.registerCandidate,
      data: data,
    );

    if (response.data is Map<String, dynamic>) {
      return AuthResponseModel.fromJson(response.data as Map<String, dynamic>);
    }
    throw const ServerException(500, 'Invalid response from server', null);
  }

  @override
  Future<AuthEntity> registerCompany({
    required String name,
    required String phone,
    required String password,
    required String passwordConfirmation,
    /* Email optional */
    String? email,
  }) async {
    final data = <String, dynamic>{
      'company_name': name,
      'name': name,
      'phone': phone,
      'password': password,
      'password_confirmation': passwordConfirmation,
    };
    if (email != null && email.isNotEmpty) {
      data['email'] = email;
    }

    final response = await _dioClient.dio.post<dynamic>(
      ApiEndpoints.registerCompany,
      data: data,
    );

    if (response.data is Map<String, dynamic>) {
      return AuthResponseModel.fromJson(response.data as Map<String, dynamic>);
    }
    throw const ServerException(500, 'Invalid response from server', null);
  }

  @override
  Future<AuthEntity> login({
    /* required String email, */
    required String phone,
    required String password,
  }) async {
    final response = await _dioClient.dio.post<dynamic>(
      ApiEndpoints.login,
      data: {
        'phone': phone,
        'email': phone, // Pass phone as both phone and email to support all backend implementations
        'password': password,
      },
    );

    if (response.data is Map<String, dynamic>) {
      return AuthResponseModel.fromJson(response.data as Map<String, dynamic>);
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
      data: {'email': email, 'code': code},
    );

    if (response.data is Map<String, dynamic>) {
      return AuthResponseModel.fromJson(response.data as Map<String, dynamic>);
    }
    throw const ServerException(500, 'Invalid response from server', null);
  }

  @override
  Future<String> resendOtp({required String email}) async {
    final response = await _dioClient.dio.post<dynamic>(
      ApiEndpoints.resendOtp,
      data: {'email': email},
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
      data: {'email': email},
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
      data: {'email': email, 'code': code},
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
        'email': email,
        'code': code,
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
      return UserModel.fromJson(userMap);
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
      return AuthResponseModel.fromJson(response.data as Map<String, dynamic>);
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
          .map(GenderModel.fromJson)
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
          .map(TermModel.fromJson)
          .toList();
    }
    throw const ServerException(500, 'Invalid terms response', null);
  }
}
