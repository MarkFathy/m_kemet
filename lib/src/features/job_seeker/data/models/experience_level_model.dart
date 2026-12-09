import 'package:m_kemet/src/features/job_seeker/domain/entities/experience_level_entity.dart';

abstract final class ExperienceLevelModel {
  static ExperienceLevelEntity fromJson(Map<String, dynamic> json) =>
      ExperienceLevelEntity(
        id: json['id'] is int
            ? json['id'] as int
            : int.tryParse(json['id']?.toString() ?? '0') ?? 0,
        name: json['name']?.toString() ?? '',
      );
}

extension ExperienceLevelModelJson on ExperienceLevelEntity {
  Map<String, dynamic> toJson() => {'id': id, 'name': name};
}
