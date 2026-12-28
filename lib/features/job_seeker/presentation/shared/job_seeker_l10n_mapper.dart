import 'package:m_kemet/features/job_seeker/data/services/candidate_media_service.dart';
import 'package:m_kemet/features/job_seeker/domain/entities/shared/job_seeker_failure.dart';
import 'package:m_kemet/features/job_seeker/presentation/profile/bloc/job_seeker_profile_state.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:material_ui/material_ui.dart';

export 'package:m_kemet/features/job_seeker/presentation/profile/bloc/job_seeker_profile_state.dart'
    show ProfileFeedback;

extension JobSeekerFailureL10n on JobSeekerFailure {
  String toLocalizedMessage(BuildContext context) {
    final s = S.of(context);
    return switch (this) {
      NetworkJobSeekerFailure() => s.networkErrorTitle,
      CancelledJobSeekerFailure() => '',
      NotFoundJobSeekerFailure() => s.serverErrorTitle,
      ConflictJobSeekerFailure(:final backendMessage) =>
        (backendMessage != null && backendMessage.trim().isNotEmpty)
            ? backendMessage
            : s.serverErrorTitle,
      FileTooLargeJobSeekerFailure(:final maxMb) =>
        s.fileSizeLimitExceeded(maxMb),
      VideoTooLargeJobSeekerFailure(:final maxMb) =>
        s.videoSizeLimitExceeded(maxMb),
      FileReadFailedJobSeekerFailure() => s.fileReadFailed,
      InvalidResponseJobSeekerFailure() => s.invalidServerResponse,
      UploadFailedJobSeekerFailure() => s.documentUploadFailed,
      VideoUploadFailedJobSeekerFailure() => s.videoUploadFailed,
      ServerJobSeekerFailure(:final backendMessage) =>
        (backendMessage != null && backendMessage.trim().isNotEmpty)
            ? backendMessage
            : s.serverErrorTitle,
    };
  }
}

extension MediaPickErrorL10n on MediaPickError {
  String? toLocalizedMessage(BuildContext context) {
    final s = S.of(context);
    return switch (this) {
      MediaPickError.cancelled => null,
      MediaPickError.cameraPermissionDenied => s.cameraPermissionDenied,
      MediaPickError.galleryPermissionDenied => s.galleryPermissionDenied,
      MediaPickError.videoTooLong => s.videoMaxDurationError,
      MediaPickError.passportScanFailed => s.passportScanError,
    };
  }
}

extension ProfileFeedbackL10n on ProfileFeedback {
  String toLocalizedMessage(BuildContext context) {
    final s = S.of(context);
    return switch (this) {
      ProfileFeedback.personalPhotoUploaded => s.uploadPersonalPhotoSuccess,
      ProfileFeedback.nationalIdUploaded => s.uploadNationalIdSuccess,
      ProfileFeedback.passportUploaded => s.uploadPassportSuccess,
      ProfileFeedback.cvUploaded => s.uploadCvSuccess,
      ProfileFeedback.videoUploaded => s.uploadVideoSuccess,
      ProfileFeedback.profileSubmitted => s.submitProfileSuccessMsg,
      ProfileFeedback.waitMediaUpload => s.waitMediaUploadMsg,
    };
  }
}
