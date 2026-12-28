import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:m_kemet/features/auth/domain/entities/lookups/gender_entity.dart';

part 'gender_model.freezed.dart';

@Freezed(toJson: false, fromJson: false)
abstract class GenderModel with _$GenderModel {
  const GenderModel._();

  const factory GenderModel({
    required int id,
    required String name,
  }) = _GenderModel;

  factory GenderModel.fromJson(Map<String, dynamic> json) => GenderModel(
    id: json['id'] is int
        ? json['id'] as int
        : int.tryParse('${json['id']}') ?? 0,
    name: json['name']?.toString() ?? '',
  );

  factory GenderModel.fromEntity(GenderEntity entity) =>
      GenderModel(id: entity.id, name: entity.name);

  GenderEntity toEntity() => GenderEntity(id: id, name: name);

  Map<String, dynamic> toJson() => {'id': id, 'name': name};
}
