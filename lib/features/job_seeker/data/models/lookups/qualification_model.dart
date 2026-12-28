import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:m_kemet/features/job_seeker/domain/entities/lookups/qualification_entity.dart';

part 'qualification_model.freezed.dart';

@Freezed(fromJson: false, toJson: false)
abstract class QualificationModel with _$QualificationModel {
  const QualificationModel._();

  const factory QualificationModel({
    required int id,
    required String name,
    String? code,
  }) = _QualificationModel;

  factory QualificationModel.fromJson(Map<String, dynamic> json) =>
      QualificationModel(
        id: json['id'] is int
            ? json['id'] as int
            : int.tryParse(json['id']?.toString() ?? '0') ?? 0,
        name: json['name']?.toString() ?? json['title']?.toString() ?? '',
        code: json['code']?.toString(),
      );

  Map<String, dynamic> toJson() => {'id': id, 'name': name, 'code': code};

  QualificationEntity toEntity() =>
      QualificationEntity(id: id, name: name, code: code);
}
