import 'package:m_kemet/src/features/job_seeker/domain/entities/qualification_entity.dart';

abstract final class QualificationModel {
  static QualificationEntity fromJson(Map<String, dynamic> json) =>
      QualificationEntity(
        id: json['id'] is int
            ? json['id'] as int
            : int.tryParse(json['id']?.toString() ?? '0') ?? 0,
        name: json['name']?.toString() ?? json['title']?.toString() ?? '',
        code: json['code']?.toString(),
      );
}

extension QualificationModelJson on QualificationEntity {
  Map<String, dynamic> toJson() => {'id': id, 'name': name, 'code': code};
}
