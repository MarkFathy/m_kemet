import 'dart:async';
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:m_kemet/src/core/extensions/context_extension.dart';
import 'package:m_kemet/src/core/extensions/sized_box_helper.dart';
import 'package:m_kemet/src/core/theme/color_manager.dart';
import 'package:m_kemet/src/core/widgets/feedback/custom_snack_bar.dart';
import 'package:m_kemet/src/core/widgets/media/image_source_selection_bottom_sheet.dart';
import 'package:m_kemet/src/core/widgets/media/video_preview_modal.dart';
import 'package:m_kemet/src/features/job_seeker/presentation/bloc/job_seeker_profile_bloc.dart';
import 'package:m_kemet/src/features/job_seeker/presentation/bloc/job_seeker_profile_state.dart';
import 'package:material_ui/material_ui.dart';
import 'package:video_player/video_player.dart';

class IntroVideoUploadCard extends StatelessWidget {
  const IntroVideoUploadCard({super.key});

  void _previewVideo(BuildContext context, JobSeekerProfileState state) {
    final file =
        state.localVideoPath != null && state.localVideoPath!.isNotEmpty
        ? File(state.localVideoPath!)
        : null;
    final url =
        state.uploadedVideo?.fileUrl ??
        state.uploadedVideo?.filePath ??
        state.profileDetail?.videoUrl;

    unawaited(
      VideoPreviewModal.show(
        context,
        file: file,
        videoUrl: url,
        title: S.of(context).introVideoTitle,
        onChange: () => _pickAndUploadVideo(context),
      ),
    );
  }

  Future<void> _pickAndUploadVideo(BuildContext context) async {
    await ImageSourceSelectionBottomSheet.show(
      context,
      title: S.of(context).chooseIntroVideo,
      cameraLabel: S.of(context).recordCamera,
      galleryLabel: S.of(context).gallery,
      cameraIcon: Icons.videocam_rounded,
      galleryIcon: Icons.video_library_rounded,
      onSourceSelected: (source) async {
        final picker = ImagePicker();
        XFile? picked;
        try {
          picked = await picker.pickVideo(
            source: source,
            maxDuration: const Duration(seconds: 60),
          );
        } on PlatformException catch (e) {
          if (!context.mounted) return;
          final isCameraDenied =
              e.code == 'camera_access_denied' || source == ImageSource.camera;
          CustomSnackBar.showError(
            context,
            message: isCameraDenied
                ? S.of(context).cameraPermissionDenied
                : S.of(context).galleryPermissionDenied,
          );
          return;
        }
        if (picked == null) return;

        final file = File(picked.path);

        // Validate video duration: maximum 1 minute (60 seconds)
        VideoPlayerController? videoController;
        try {
          videoController = VideoPlayerController.file(file);
          await videoController.initialize();
          final duration = videoController.value.duration;

          if (duration.inSeconds > 60) {
            if (context.mounted) {
              CustomSnackBar.showError(
                context,
                message: S.of(context).videoMaxDurationError,
              );
            }
            return;
          }
        } on Object catch (_) {
          // If video controller initialization fails, allow flow to proceed
        } finally {
          await videoController?.dispose();
        }

        if (context.mounted) {
          await context.read<JobSeekerProfileBloc>().uploadIntroVideo(file);
        }
      },
    );
  }

  @override
  Widget build(
    BuildContext context,
  ) => BlocBuilder<JobSeekerProfileBloc, JobSeekerProfileState>(
    buildWhen: (previous, current) =>
        previous.videoStatus != current.videoStatus ||
        previous.videoUploadProgress != current.videoUploadProgress ||
        previous.uploadedVideo != current.uploadedVideo ||
        previous.localVideoPath != current.localVideoPath ||
        previous.profileDetail?.videoUrl != current.profileDetail?.videoUrl,
    builder: (context, state) {
      final isUploaded = state.isVideoUploaded;
      final isUploading = state.videoStatus == DocumentUploadStatus.uploading;
      final fileName =
          state.uploadedVideo?.originalName ??
          state.localVideoPath?.split(Platform.pathSeparator).last;

      return Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
          color: context.colors.onPrimary,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isUploaded ? context.statusColors.success : context.colors.outline,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: isUploaded
                        ? context.statusColors.successContainer
                        : context.colors.secondaryContainer,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(
                    isUploaded
                        ? Icons.check_circle_outline_rounded
                        : Icons.videocam_rounded,
                    color: isUploaded
                        ? context.statusColors.success
                        : context.statusColors.warning,
                    size: 22,
                  ),
                ),
                12.szW,
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        S.of(context).introVideoTitle,
                        style: context.textTheme.titleMedium,
                      ),
                      4.szH,
                      Text(
                        S.of(context).introVideoDurationLimit,
                        style: context.textTheme.labelLarge?.copyWith(color: context.colors.onSurfaceVariant, fontWeight: FontWeight.w400),
                      ),
                    ],
                  ),
                ),
                if (isUploaded)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: context.statusColors.successContainer,
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Text(
                      S.of(context).uploadedBadge,
                      style: context.textTheme.labelMedium?.copyWith(
                        color: context.statusColors.success,
                      ),
                    ),
                  )
                else
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: context.colors.errorContainer,
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Text(
                      S.of(context).requiredBadge,
                      style: context.textTheme.labelMedium?.copyWith(
                        color: context.colors.error,
                      ),
                    ),
                  ),
              ],
            ),

            12.szH,

            // Instructions Callout
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: context.colors.surface,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: context.statusColors.warning.withValues(alpha: 0.4),
                ),
              ),
              child: Row(
                children: [
                  const Icon(
                    Icons.lightbulb_outline_rounded,
                    color: AppColors.warningAmber,
                    size: 20,
                  ),
                  8.szW,
                  Expanded(
                    child: Text(
                      S.of(context).introVideoDesc,
                      style: context.textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w500, 
                        height: 1.4,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            14.szH,

            if (isUploading)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: Column(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(6),
                      child: LinearProgressIndicator(
                        value: state.videoUploadProgress > 0
                            ? state.videoUploadProgress
                            : null,
                        minHeight: 8,
                        backgroundColor: context.colors.outline,
                        valueColor: const AlwaysStoppedAnimation<Color>(
                          AppColors.darkNavy,
                        ),
                      ),
                    ),
                    8.szH,
                    Text(
                      state.videoUploadProgress > 0
                          ? S
                                .of(context)
                                .uploadingIntroVideoWithProgress(
                                  (state.videoUploadProgress * 100).toInt(),
                                )
                          : S.of(context).uploadingIntroVideo,
                      style: context.textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w500),
                    ),
                  ],
                ),
              )
            else if (isUploaded)
              Row(
                children: [
                  // Play & Watch Video Button
                  Expanded(
                    flex: 3,
                    child: ElevatedButton.icon(
                      onPressed: () => _previewVideo(context, state),
                      icon: const Icon(
                        Icons.play_circle_fill_rounded,
                        color: Colors.white,
                        size: 20,
                      ),
                      label: Text(
                        S.of(context).watchVideo,
                        style: context.textTheme.titleSmall?.copyWith(color: context.colors.onPrimary, fontWeight: FontWeight.w700),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: context.colors.primary,
                        elevation: 0,
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                    ),
                  ),
                  10.szW,
                  // Change Button
                  Expanded(
                    flex: 2,
                    child: OutlinedButton.icon(
                      onPressed: () => _pickAndUploadVideo(context),
                      icon: const Icon(
                        Icons.refresh_rounded,
                        color: AppColors.darkNavy,
                        size: 18,
                      ),
                      label: Text(
                        S.of(context).changeMedia,
                        style: context.textTheme.labelLarge,
                      ),
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(color: AppColors.borderGrey),
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            if (isUploaded && fileName != null) ...[
              8.szH,
              Row(
                children: [
                  const Icon(
                    Icons.attachment_rounded,
                    size: 14,
                    color: AppColors.greyColor,
                  ),
                  4.szW,
                  Expanded(
                    child: Text(
                      fileName,
                      style: context.textTheme.bodySmall?.copyWith(fontWeight: FontWeight.w500),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ],
            if (!isUploaded && !isUploading)
              InkWell(
                onTap: () => _pickAndUploadVideo(context),
                borderRadius: BorderRadius.circular(12),
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(
                    vertical: 14,
                    horizontal: 14,
                  ),
                  decoration: BoxDecoration(
                    color: context.colors.secondaryContainer,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: context.colors.outline),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(
                        Icons.video_call_rounded,
                        size: 20,
                        color: AppColors.darkNavy,
                      ),
                      8.szW,
                      Flexible(
                        child: Text(
                          S.of(context).chooseVideoOrRecord,
                          textAlign: TextAlign.center,
                          style: context.textTheme.titleSmall,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
      );
    },
  );
}
