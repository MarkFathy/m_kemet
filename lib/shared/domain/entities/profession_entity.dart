import 'package:freezed_annotation/freezed_annotation.dart';

part 'profession_entity.freezed.dart';

@freezed
abstract class ProfessionEntity with _$ProfessionEntity {
  const factory ProfessionEntity({
    required int id,
    required String name,
    String? category,
  }) = _ProfessionEntity;
}
