import 'package:m_kemet/src/features/auth/domain/entities/country_entity.dart';

abstract final class CountryModel {
  static CountryEntity fromJson(Map<String, dynamic> json) => CountryEntity(
    id: json['id'] as int,
    name: json['name']?.toString() ?? '',
    code: json['code']?.toString(),
    flag: json['flag']?.toString(),
  );
}

extension CountryModelJson on CountryEntity {
  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'code': code,
    'flag': flag,
  };
}
