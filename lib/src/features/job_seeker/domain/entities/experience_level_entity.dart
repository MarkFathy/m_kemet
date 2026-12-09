import 'package:freezed_annotation/freezed_annotation.dart';

part 'experience_level_entity.freezed.dart';

@freezed
abstract class ExperienceLevelEntity with _$ExperienceLevelEntity {
  const factory ExperienceLevelEntity({required int id, required String name}) =
      _ExperienceLevelEntity;
}
