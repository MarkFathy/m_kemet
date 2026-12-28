import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:m_kemet/features/user_type_selection/domain/entities/user_type/user_type.dart';

part 'user_entity.freezed.dart';

@freezed
abstract class UserEntity with _$UserEntity {
  const factory UserEntity({
    required String id,
    required String email,
    required String name,
    required UserType userType,
    String? phone,
    @Default(false) bool isVerified,
    String? status,
    int? countryId,
    String? countryName,
    String? countryCode,
    String? countryFlag,
    String? birthDate,
    int? genderId,
    String? gender,
    String? avatar,
    String? companyName,
    String? crNumber,
    String? location,
  }) = _UserEntity;
}
