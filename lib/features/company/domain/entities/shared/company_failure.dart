import 'package:freezed_annotation/freezed_annotation.dart';

part 'company_failure.freezed.dart';

/// Typed failure codes for the `company` feature.
///
/// Presentation maps these to localized copy via `S.of(context)` so neither
/// `data/`, `domain/`, nor `presentation/*/bloc/` ever calls `S.current`.
@freezed
sealed class CompanyFailure with _$CompanyFailure {
  const factory CompanyFailure.network() = NetworkCompanyFailure;

  const factory CompanyFailure.cancelled() = CancelledCompanyFailure;

  const factory CompanyFailure.notFound() = NotFoundCompanyFailure;

  const factory CompanyFailure.conflict({String? backendMessage}) =
      ConflictCompanyFailure;

  const factory CompanyFailure.invalidResponse() =
      InvalidResponseCompanyFailure;

  const factory CompanyFailure.server({
    int? statusCode,
    String? backendMessage,
  }) = ServerCompanyFailure;
}
