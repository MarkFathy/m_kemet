import 'package:m_kemet/features/candidate_search/domain/entities/shared/candidate_search_failure.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:material_ui/material_ui.dart';

extension CandidateSearchFailureL10n on CandidateSearchFailure {
  bool get isNetworkFailure => this is NetworkCandidateSearchFailure;

  String toLocalizedMessage(BuildContext context) {
    final s = S.of(context);
    return switch (this) {
      NetworkCandidateSearchFailure() => s.noInternetTitle,
      CancelledCandidateSearchFailure() => '',
      NotFoundCandidateSearchFailure() => s.serverErrorTitle,
      InvalidResponseCandidateSearchFailure() => s.invalidServerResponse,
      ServerCandidateSearchFailure(:final backendMessage) =>
        (backendMessage != null && backendMessage.trim().isNotEmpty)
            ? backendMessage
            : s.serverErrorTitle,
    };
  }
}
