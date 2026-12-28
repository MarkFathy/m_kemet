import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:m_kemet/features/auth/domain/entities/terms/term_entity.dart';

part 'term_model.freezed.dart';

@Freezed(toJson: false, fromJson: false)
abstract class TermModel with _$TermModel {
  const TermModel._();

  const factory TermModel({
    required int id,
    required String slug,
    required String title,
    required String desc,
    @Default(true) bool isActive,
    @Default(0) int sortOrder,
  }) = _TermModel;

  factory TermModel.fromJson(Map<String, dynamic> json) => TermModel(
    id: json['id'] as int? ?? 0,
    slug: json['slug'] as String? ?? '',
    title: json['title'] as String? ?? '',
    desc: json['desc'] as String? ?? '',
    isActive: json['is_active'] as bool? ?? true,
    sortOrder: json['sort_order'] as int? ?? 0,
  );

  factory TermModel.fromEntity(TermEntity entity) => TermModel(
    id: entity.id,
    slug: entity.slug,
    title: entity.title,
    desc: entity.desc,
    isActive: entity.isActive,
    sortOrder: entity.sortOrder,
  );

  TermEntity toEntity() => TermEntity(
    id: id,
    slug: slug,
    title: title,
    desc: desc,
    isActive: isActive,
    sortOrder: sortOrder,
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'slug': slug,
    'title': title,
    'desc': desc,
    'is_active': isActive,
    'sort_order': sortOrder,
  };
}
