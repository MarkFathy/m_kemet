import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:m_kemet/shared/domain/entities/candidate_entity.dart';

part 'company_contact_request_entity.freezed.dart';

@Freezed(toJson: false, fromJson: false)
abstract class CompanyContactRequestEntity with _$CompanyContactRequestEntity {
  const factory CompanyContactRequestEntity({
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
  }) = _CompanyContactRequestEntity;
}
