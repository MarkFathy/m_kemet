import 'package:freezed_annotation/freezed_annotation.dart';

part 'candidate_search_failure.freezed.dart';

/// Typed failure codes for the `candidate_search` feature.
///
/// Presentation maps these to localized copy via `S.of(context)` so neither
/// `data/`, `domain/`, nor `presentation/bloc/` ever calls `S.current`.
@freezed
sealed class CandidateSearchFailure with _$CandidateSearchFailure {
  const factory CandidateSearchFailure.network() = NetworkCandidateSearchFailure;

  const factory CandidateSearchFailure.cancelled() =
      CancelledCandidateSearchFailure;

  const factory CandidateSearchFailure.notFound() =
      NotFoundCandidateSearchFailure;

  const factory CandidateSearchFailure.invalidResponse() =
      InvalidResponseCandidateSearchFailure;

  const factory CandidateSearchFailure.server({
    int? statusCode,
    String? backendMessage,
  }) = ServerCandidateSearchFailure;
}
