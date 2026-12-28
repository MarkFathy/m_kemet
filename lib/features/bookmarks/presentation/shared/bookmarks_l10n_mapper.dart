import 'package:m_kemet/features/bookmarks/domain/entities/shared/bookmarks_failure.dart';
import 'package:m_kemet/features/bookmarks/presentation/saved/bloc/bookmarks_state.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:material_ui/material_ui.dart';

extension BookmarksFailureL10n on BookmarksFailure {
  String toLocalizedMessage(BuildContext context) {
    final s = S.of(context);
    return switch (this) {
      NetworkBookmarksFailure() => s.noInternetTitle,
      CancelledBookmarksFailure() => '',
      NotFoundBookmarksFailure() => s.serverErrorTitle,
      InvalidResponseBookmarksFailure() => s.invalidServerResponse,
      ServerBookmarksFailure(:final backendMessage) =>
        (backendMessage != null && backendMessage.trim().isNotEmpty)
            ? backendMessage
            : s.serverErrorTitle,
    };
  }
}

extension BookmarksFeedbackL10n on BookmarksFeedback {
  String toLocalizedMessage(BuildContext context) {
    final s = S.of(context);
    return switch (this) {
      BookmarksFeedback.added => s.bookmarkAddedSuccess,
      BookmarksFeedback.removed => s.bookmarkRemovedSuccess,
    };
  }
}
