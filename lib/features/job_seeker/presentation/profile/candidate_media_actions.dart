import 'dart:async';
import 'dart:io';

import 'package:m_kemet/core/di/service_locator.dart';
import 'package:m_kemet/core/widgets/feedback/custom_snack_bar.dart';
import 'package:m_kemet/core/widgets/media/crop_image_modal.dart';
import 'package:m_kemet/core/widgets/media/image_source_selection_bottom_sheet.dart';
import 'package:m_kemet/features/job_seeker/data/services/candidate_media_service.dart';
import 'package:m_kemet/features/job_seeker/presentation/profile/bloc/job_seeker_profile_bloc.dart';
import 'package:m_kemet/features/job_seeker/presentation/profile/bloc/job_seeker_profile_event.dart';
import 'package:m_kemet/features/job_seeker/presentation/profile/bloc/job_seeker_profile_state.dart';
import 'package:m_kemet/features/job_seeker/presentation/shared/job_seeker_l10n_mapper.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:material_ui/material_ui.dart';

/// Thin presentation coordinator bridging [CandidateMediaService] and
/// [JobSeekerProfileBloc] so upload widgets remain pure presentation.
Future<void> pickAndUploadDocumentImage({
  required BuildContext context,
  required JobSeekerProfileBloc bloc,
  required CandidateDocumentSlot slot,
  required String title,
  double? initialAspectRatio,
  CandidateMediaService? mediaService,
}) async {
  final service = mediaService ?? sl<CandidateMediaService>();
  final s = S.of(context);

  await ImageSourceSelectionBottomSheet.show(
    context,
    title: title,
    cameraLabel: s.camera,
    galleryLabel: s.gallery,
    onSourceSelected: (source) async {
      final result = await service.pickImage(source: source);
      if (!context.mounted) return;

      await result.fold(
        (err) async {
          final msg = err.toLocalizedMessage(context);
          if (msg != null) CustomSnackBar.showError(context, message: msg);
        },
        (picked) async {
          var filePath = picked.filePath;
          try {
            final cropped = await CropImageModal.show(
              context,
              imageFile: File(picked.filePath),
              title: title,
              initialAspectRatio: initialAspectRatio,
            );
            if (cropped == null) return;
            filePath = cropped.path;
          } on Object catch (_) {
            filePath = picked.filePath;
          }
          try {
            bloc.add(
              JobSeekerProfileEvent.documentUploadRequested(
                slot: slot,
                filePath: filePath,
              ),
            );
          } finally {
            await service.cleanupTempFile(
              picked.tempFileToDelete,
              originalPath: picked.filePath,
            );
          }
        },
      );
    },
  );
}

Future<void> scanAndUploadPassportDocument({
  required BuildContext context,
  required JobSeekerProfileBloc bloc,
  CandidateMediaService? mediaService,
}) async {
  final service = mediaService ?? sl<CandidateMediaService>();
  if (!Platform.isAndroid) {
    await pickAndUploadDocumentImage(
      context: context,
      bloc: bloc,
      slot: CandidateDocumentSlot.passport,
      title: S.of(context).cropPhoto,
      mediaService: service,
    );
    return;
  }

  bloc.add(const JobSeekerProfileEvent.passportUploadingStarted());
  final result = await service.scanPassport();
  if (!context.mounted) return;

  await result.fold(
    (err) async {
      bloc.add(const JobSeekerProfileEvent.passportStatusResetRequested());
      final msg = err.toLocalizedMessage(context);
      if (msg != null) CustomSnackBar.showError(context, message: msg);
    },
    (picked) async {
      final done = Completer<void>();
      try {
        bloc.add(
          JobSeekerProfileEvent.documentUploadRequested(
            slot: CandidateDocumentSlot.passport,
            filePath: picked.filePath,
            completion: done,
          ),
        );
        await done.future;
      } finally {
        await service.cleanupTempFile(
          picked.tempFileToDelete,
          originalPath: picked.filePath,
        );
      }
    },
  );
}

Future<void> pickAndUploadCvDocument({
  required BuildContext context,
  required JobSeekerProfileBloc bloc,
  CandidateMediaService? mediaService,
}) async {
  final service = mediaService ?? sl<CandidateMediaService>();
  final result = await service.pickDocumentFile();
  if (!context.mounted) return;

  result.fold(
    (err) {
      final msg = err.toLocalizedMessage(context);
      if (msg != null) CustomSnackBar.showError(context, message: msg);
    },
    (picked) => bloc.add(
      JobSeekerProfileEvent.documentUploadRequested(
        slot: CandidateDocumentSlot.cv,
        filePath: picked.filePath,
      ),
    ),
  );
}

Future<void> pickAndUploadIntroVideo({
  required BuildContext context,
  required JobSeekerProfileBloc bloc,
  CandidateMediaService? mediaService,
}) async {
  final service = mediaService ?? sl<CandidateMediaService>();
  final s = S.of(context);

  await ImageSourceSelectionBottomSheet.show(
    context,
    title: s.chooseIntroVideo,
    cameraLabel: s.recordCamera,
    galleryLabel: s.gallery,
    cameraIcon: Icons.videocam_rounded,
    galleryIcon: Icons.video_library_rounded,
    onSourceSelected: (source) async {
      final result = await service.pickVideo(source: source);
      if (!context.mounted) return;

      result.fold(
        (err) {
          final msg = err.toLocalizedMessage(context);
          if (msg != null) CustomSnackBar.showError(context, message: msg);
        },
        (picked) => bloc.add(
          JobSeekerProfileEvent.introVideoUploadRequested(
            filePath: picked.filePath,
          ),
        ),
      );
    },
  );
}
