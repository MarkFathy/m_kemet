import 'package:m_kemet/src/features/job_seeker/domain/entities/profession_entity.dart';

abstract final class ProfessionModel {
  static ProfessionEntity fromJson(
    Map<String, dynamic> json,
  ) => ProfessionEntity(
    id: json['id'] is int
        ? json['id'] as int
        : int.tryParse(json['id']?.toString() ?? '0') ?? 0,
    // API returns "title" field — fall back to "name" for future compatibility
    name: json['title']?.toString() ?? json['name']?.toString() ?? '',
    category: json['category']?.toString(),
  );
}

extension ProfessionModelJson on ProfessionEntity {
  Map<String, dynamic> toJson() => {
    'id': id,
    'title': name,
    'category': category,
  };
}
