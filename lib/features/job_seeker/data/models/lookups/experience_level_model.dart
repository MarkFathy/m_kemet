import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:m_kemet/features/job_seeker/domain/entities/lookups/experience_level_entity.dart';

part 'experience_level_model.freezed.dart';

@Freezed(fromJson: false, toJson: false)
abstract class ExperienceLevelModel with _$ExperienceLevelModel {
  const ExperienceLevelModel._();

  const factory ExperienceLevelModel({
    required int id,
    required String name,
  }) = _ExperienceLevelModel;

  factory ExperienceLevelModel.fromJson(Map<String, dynamic> json) =>
      ExperienceLevelModel(
        id: json['id'] is int
            ? json['id'] as int
            : int.tryParse(json['id']?.toString() ?? '0') ?? 0,
        name: json['name']?.toString() ?? '',
      );

  Map<String, dynamic> toJson() => {'id': id, 'name': name};

  ExperienceLevelEntity toEntity() => ExperienceLevelEntity(id: id, name: name);
}
