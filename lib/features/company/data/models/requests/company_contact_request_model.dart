import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:m_kemet/features/company/domain/entities/requests/company_contact_request_entity.dart';
import 'package:m_kemet/shared/data/models/candidate_model.dart';
import 'package:m_kemet/shared/domain/entities/candidate_entity.dart';

part 'company_contact_request_model.freezed.dart';

@Freezed(toJson: false, fromJson: false)
abstract class CompanyContactRequestModel with _$CompanyContactRequestModel {
  const CompanyContactRequestModel._();

  const factory CompanyContactRequestModel({
    required int id,
    required String name,
    required String profession,
    required String status,
    required String statusLabel,
    String? code,
    String? requestDate,
    String? createdAt,
    String? notes,
    CandidateEntity? candidate,
  }) = _CompanyContactRequestModel;

  factory CompanyContactRequestModel.fromJson(Map<String, dynamic> json) {
    CandidateEntity? candidateEntity;
    if (json['candidate'] is Map<String, dynamic>) {
      candidateEntity = CandidateModel.fromJson(
        json['candidate'] as Map<String, dynamic>,
      );
    }

    return CompanyContactRequestModel(
      id: json['id'] is int
          ? json['id'] as int
          : int.tryParse('${json['id']}') ?? 0,
      code: json['code']?.toString(),
      name: json['name']?.toString() ?? candidateEntity?.name ?? '',
      profession:
          json['profession']?.toString() ?? candidateEntity?.profession ?? '',
      requestDate: json['request_date']?.toString(),
      createdAt: json['created_at']?.toString(),
      status: json['status']?.toString() ?? 'pending',
      statusLabel: json['status_label']?.toString() ?? '',
      notes: json['notes']?.toString(),
      candidate: candidateEntity,
    );
  }

  factory CompanyContactRequestModel.fromEntity(
    CompanyContactRequestEntity entity,
  ) => CompanyContactRequestModel(
    id: entity.id,
    code: entity.code,
    name: entity.name,
    profession: entity.profession,
    requestDate: entity.requestDate,
    createdAt: entity.createdAt,
    status: entity.status,
    statusLabel: entity.statusLabel,
    notes: entity.notes,
    candidate: entity.candidate,
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'code': code,
    'name': name,
    'profession': profession,
    'request_date': requestDate,
    'created_at': createdAt,
    'status': status,
    'status_label': statusLabel,
    'notes': notes,
  };

  CompanyContactRequestEntity toEntity() => CompanyContactRequestEntity(
    id: id,
    code: code,
    name: name,
    profession: profession,
    requestDate: requestDate,
    createdAt: createdAt,
    status: status,
    statusLabel: statusLabel,
    notes: notes,
    candidate: candidate,
  );
}
