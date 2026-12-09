import 'package:m_kemet/src/features/auth/domain/entities/term_entity.dart';

abstract final class TermModel {
  static TermEntity fromJson(Map<String, dynamic> json) => TermEntity(
    id: json['id'] as int? ?? 0,
    slug: json['slug'] as String? ?? '',
    title: json['title'] as String? ?? '',
    desc: json['desc'] as String? ?? '',
    isActive: json['is_active'] as bool? ?? true,
    sortOrder: json['sort_order'] as int? ?? 0,
  );
}

extension TermModelJson on TermEntity {
  Map<String, dynamic> toJson() => {
    'id': id,
    'slug': slug,
    'title': title,
    'desc': desc,
    'is_active': isActive,
    'sort_order': sortOrder,
  };
}
