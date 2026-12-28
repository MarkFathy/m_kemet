import 'package:freezed_annotation/freezed_annotation.dart';

part 'job_seeker_failure.freezed.dart';

/// Typed failure codes for the `job_seeker` feature.
///
/// Presentation maps these to localized copy via `S.of(context)` so neither
/// `data/`, `domain/`, nor `presentation/bloc/` ever calls `S.current`.
@freezed
sealed class JobSeekerFailure with _$JobSeekerFailure {
  const factory JobSeekerFailure.network() = NetworkJobSeekerFailure;

  const factory JobSeekerFailure.cancelled() = CancelledJobSeekerFailure;

  const factory JobSeekerFailure.notFound() = NotFoundJobSeekerFailure;

  const factory JobSeekerFailure.conflict({String? backendMessage}) =
      ConflictJobSeekerFailure;

  const factory JobSeekerFailure.fileTooLarge({required int maxMb}) =
      FileTooLargeJobSeekerFailure;

  const factory JobSeekerFailure.videoTooLarge({required int maxMb}) =
      VideoTooLargeJobSeekerFailure;

  const factory JobSeekerFailure.fileReadFailed() =
      FileReadFailedJobSeekerFailure;

  const factory JobSeekerFailure.invalidResponse() =
      InvalidResponseJobSeekerFailure;

  const factory JobSeekerFailure.uploadFailed() = UploadFailedJobSeekerFailure;

  const factory JobSeekerFailure.videoUploadFailed() =
      VideoUploadFailedJobSeekerFailure;

  const factory JobSeekerFailure.server({
    int? statusCode,
    String? backendMessage,
  }) = ServerJobSeekerFailure;
}
