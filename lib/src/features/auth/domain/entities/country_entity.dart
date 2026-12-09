import 'package:freezed_annotation/freezed_annotation.dart';

part 'country_entity.freezed.dart';

@freezed
abstract class CountryEntity with _$CountryEntity {
  const factory CountryEntity({
    required int id,
    required String name,
    String? code,
    String? flag,
  }) = _CountryEntity;
}
