import 'package:freezed_annotation/freezed_annotation.dart';

part 'bookmarks_failure.freezed.dart';

@freezed
sealed class BookmarksFailure with _$BookmarksFailure {
  const factory BookmarksFailure.network() = NetworkBookmarksFailure;
  const factory BookmarksFailure.cancelled() = CancelledBookmarksFailure;
  const factory BookmarksFailure.notFound() = NotFoundBookmarksFailure;
  const factory BookmarksFailure.invalidResponse() =
      InvalidResponseBookmarksFailure;
  const factory BookmarksFailure.server({
    int? statusCode,
    String? backendMessage,
  }) = ServerBookmarksFailure;
}
