import 'package:freezed_annotation/freezed_annotation.dart';

part 'qualification_entity.freezed.dart';

@freezed
abstract class QualificationEntity with _$QualificationEntity {
  const factory QualificationEntity({
    required int id,
    required String name,
    String? code,
  }) = _QualificationEntity;
}
