import 'package:freezed_annotation/freezed_annotation.dart';

part 'contact_request_result_entity.freezed.dart';

@Freezed(toJson: false, fromJson: false)
abstract class ContactRequestResultEntity with _$ContactRequestResultEntity {
  const factory ContactRequestResultEntity({
    String? message,
    String? statusLabel,
  }) = _ContactRequestResultEntity;
}
