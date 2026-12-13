import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:m_kemet/src/features/job_seeker/domain/entities/company_listing_entity.dart';

part 'company_detail_state.freezed.dart';

enum CompanyDetailStatus { initial, loading, success, failure }

@freezed
abstract class CompanyDetailState with _$CompanyDetailState {
  const factory CompanyDetailState({
    required int companyId,
    CompanyListingEntity? company,
    @Default(CompanyDetailStatus.initial) CompanyDetailStatus status,
    String? errorMessage,
  }) = _CompanyDetailState;
}
