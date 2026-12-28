import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:m_kemet/features/job_seeker/domain/entities/companies/company_listing_entity.dart';
import 'package:m_kemet/features/job_seeker/domain/entities/shared/job_seeker_failure.dart';

part 'company_detail_state.freezed.dart';

enum CompanyDetailStatus { initial, loading, success, failure }

@freezed
abstract class CompanyDetailState with _$CompanyDetailState {
  const factory CompanyDetailState({
    required int companyId,
    CompanyListingEntity? company,
    @Default(CompanyDetailStatus.initial) CompanyDetailStatus status,
    JobSeekerFailure? failure,
    @Default(false) bool canApply,
    String? candidateApprovalStatus,
    String? candidateRejectionReason,
    @Default(false) bool isApplying,
    @Default(false) bool applySuccess,
    JobSeekerFailure? applyFailure,
  }) = _CompanyDetailState;
}
