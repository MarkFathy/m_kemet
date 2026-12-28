import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:m_kemet/features/company/domain/entities/candidate_detail/contact_request_result_entity.dart';

part 'contact_request_result_model.freezed.dart';

@Freezed(toJson: false, fromJson: false)
abstract class ContactRequestResultModel with _$ContactRequestResultModel {
  const ContactRequestResultModel._();

  const factory ContactRequestResultModel({
    String? message,
    String? statusLabel,
  }) = _ContactRequestResultModel;

  factory ContactRequestResultModel.fromJson(Map<String, dynamic> json) {
    String? statusLabel;
    final payload = json['data'];
    if (payload is Map<String, dynamic>) {
      final application = payload['application'];
      if (application is Map<String, dynamic> &&
          application['status_label'] != null) {
        final raw = application['status_label'].toString().trim();
        if (raw.isNotEmpty) {
          statusLabel = raw;
        }
      }
    }
    return ContactRequestResultModel(
      message: json['message']?.toString(),
      statusLabel: statusLabel,
    );
  }

  ContactRequestResultEntity toEntity() => ContactRequestResultEntity(
    message: message,
    statusLabel: statusLabel,
  );
}
