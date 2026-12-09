import 'package:m_kemet/src/features/auth/domain/entities/gender_entity.dart';

abstract final class GenderModel {
  static GenderEntity fromJson(Map<String, dynamic> json) =>
      GenderEntity(id: json['id'] as int, name: json['name']?.toString() ?? '');
}

extension GenderModelJson on GenderEntity {
  Map<String, dynamic> toJson() => {'id': id, 'name': name};
}
