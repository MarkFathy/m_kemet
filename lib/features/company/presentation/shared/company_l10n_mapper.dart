import 'package:m_kemet/features/company/domain/entities/shared/company_failure.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:material_ui/material_ui.dart';

extension CompanyFailureL10n on CompanyFailure {
  bool get isNetworkFailure => this is NetworkCompanyFailure;

  String toLocalizedMessage(BuildContext context) {
    final s = S.of(context);
    return switch (this) {
      NetworkCompanyFailure() => s.noInternetTitle,
      CancelledCompanyFailure() => '',
      NotFoundCompanyFailure() => s.serverErrorTitle,
      InvalidResponseCompanyFailure() => s.invalidServerResponse,
      ConflictCompanyFailure(:final backendMessage) =>
        (backendMessage != null && backendMessage.trim().isNotEmpty)
            ? backendMessage
            : s.serverErrorTitle,
      ServerCompanyFailure(:final backendMessage) =>
        (backendMessage != null && backendMessage.trim().isNotEmpty)
            ? backendMessage
            : s.serverErrorTitle,
    };
  }
}
