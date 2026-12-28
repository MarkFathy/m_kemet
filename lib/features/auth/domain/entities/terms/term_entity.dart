import 'package:freezed_annotation/freezed_annotation.dart';

part 'term_entity.freezed.dart';

@freezed
abstract class TermEntity with _$TermEntity {
  const factory TermEntity({
    required int id,
    required String slug,
    required String title,
    required String desc,
    @Default(true) bool isActive,
    @Default(0) int sortOrder,
  }) = _TermEntity;
}
