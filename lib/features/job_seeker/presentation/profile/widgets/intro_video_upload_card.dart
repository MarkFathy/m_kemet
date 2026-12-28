import 'dart:async';
import 'dart:io';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:m_kemet/core/extensions/context_extension.dart';
import 'package:m_kemet/core/extensions/sized_box_helper.dart';
import 'package:m_kemet/core/widgets/media/video_preview_modal.dart';
import 'package:m_kemet/features/job_seeker/presentation/profile/bloc/job_seeker_profile_bloc.dart';
import 'package:m_kemet/features/job_seeker/presentation/profile/bloc/job_seeker_profile_state.dart';
import 'package:m_kemet/features/job_seeker/presentation/profile/candidate_media_actions.dart';
import 'package:m_kemet/features/job_seeker/presentation/profile/widgets/document_status_badge.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:material_ui/material_ui.dart';

class IntroVideoUploadCard extends StatelessWidget {
  const IntroVideoUploadCard({super.key});

  String? _fileName(String? originalName, String? localPath) {
    if (originalName != null && originalName.isNotEmpty) return originalName;
    if (localPath == null || localPath.isEmpty) return null;
    final sepIndex = localPath.lastIndexOf(RegExp(r'[/\\]'));
    return sepIndex >= 0 ? localPath.substring(sepIndex + 1) : localPath;
  }

  void _previewVideo(BuildContext context, JobSeekerProfileState state) {
    final bloc = context.read<JobSeekerProfileBloc>();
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
        onChange: () =>
            unawaited(pickAndUploadIntroVideo(context: context, bloc: bloc)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) =>
      BlocBuilder<JobSeekerProfileBloc, JobSeekerProfileState>(
        // Excludes videoUploadProgress so progress ticks only rebuild _VideoUploadProgressBar.
        buildWhen: (previous, current) =>
            previous.videoStatus != current.videoStatus ||
            previous.uploadedVideo != current.uploadedVideo ||
            previous.localVideoPath != current.localVideoPath ||
            previous.profileDetail?.videoUrl != current.profileDetail?.videoUrl,
        builder: (context, state) {
          final bloc = context.read<JobSeekerProfileBloc>();
          final s = S.of(context);
          final isUploaded = state.isVideoUploaded;
          final isUploading =
              state.videoStatus == DocumentUploadStatus.uploading;
          final fileName = _fileName(
            state.uploadedVideo?.originalName,
            state.localVideoPath,
          );

          return Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            decoration: BoxDecoration(
              color: context.colors.onPrimary,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: isUploaded
                    ? context.statusColors.success
                    : context.colors.outline,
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
                        spacing: 4,
                        children: [
                          Text(
                            s.introVideoTitle,
                            style: context.textTheme.titleMedium,
                          ),
                          Text(
                            s.introVideoDurationLimit,
                            style: context.textTheme.labelLarge?.copyWith(
                              color: context.colors.onSurfaceVariant,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ],
                      ),
                    ),
                    DocumentStatusBadge(isUploaded: isUploaded),
                  ],
                ),
                12.szH,
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: context.colors.surface,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: context.statusColors.warning.withValues(
                        alpha: 0.4,
                      ),
                    ),
                  ),
                  child: Row(
                    spacing: 8,
                    children: [
                      Icon(
                        Icons.lightbulb_outline_rounded,
                        color: context.statusColors.warning,
                        size: 20,
                      ),
                      Expanded(
                        child: Text(
                          s.introVideoDesc,
                          style: context.textTheme.labelLarge?.copyWith(
                            fontWeight: FontWeight.w500,
                            height: 1.4,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                14.szH,
                if (isUploading)
                  const _VideoUploadProgressBar()
                else if (isUploaded)
                  _VideoUploadedActions(
                    onWatchTap: () => _previewVideo(context, state),
                    onChangeTap: () => unawaited(
                      pickAndUploadIntroVideo(context: context, bloc: bloc),
                    ),
                  ),
                if (isUploaded && fileName != null) ...[
                  8.szH,
                  Row(
                    spacing: 4,
                    children: [
                      Icon(
                        Icons.attachment_rounded,
                        size: 14,
                        color: context.colors.onSurfaceVariant,
                      ),
                      Expanded(
                        child: Text(
                          fileName,
                          style: context.textTheme.bodySmall?.copyWith(
                            fontWeight: FontWeight.w500,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ],
                if (!isUploaded && !isUploading)
                  InkWell(
                    onTap: () => unawaited(
                      pickAndUploadIntroVideo(context: context, bloc: bloc),
                    ),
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
                        spacing: 8,
                        children: [
                          Icon(
                            Icons.video_call_rounded,
                            size: 20,
                            color: context.colors.primary,
                          ),
                          Flexible(
                            child: Text(
                              s.chooseVideoOrRecord,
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

class _VideoUploadProgressBar extends StatelessWidget {
  const _VideoUploadProgressBar();

  @override
  Widget build(BuildContext context) =>
      BlocSelector<JobSeekerProfileBloc, JobSeekerProfileState, double>(
        selector: (state) => state.videoUploadProgress,
        builder: (context, progress) => Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Column(
            spacing: 8,
            children: [
              LinearProgressIndicator(
                value: progress > 0 ? progress : null,
                minHeight: 8,
                borderRadius: BorderRadius.circular(6),
                backgroundColor: context.colors.outline,
                valueColor: AlwaysStoppedAnimation<Color>(
                  context.colors.primary,
                ),
              ),
              Text(
                progress > 0
                    ? S
                          .of(context)
                          .uploadingIntroVideoWithProgress(
                            (progress * 100).toInt(),
                          )
                    : S.of(context).uploadingIntroVideo,
                style: context.textTheme.labelLarge?.copyWith(
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      );
}

class _VideoUploadedActions extends StatelessWidget {
  final VoidCallback onWatchTap;
  final VoidCallback onChangeTap;

  const _VideoUploadedActions({
    required this.onWatchTap,
    required this.onChangeTap,
  });

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    return Row(
      spacing: 10,
      children: [
        Expanded(
          flex: 3,
          child: ElevatedButton.icon(
            onPressed: onWatchTap,
            icon: Icon(
              Icons.play_circle_fill_rounded,
              color: context.colors.onPrimary,
              size: 20,
            ),
            label: Text(
              s.watchVideo,
              style: context.textTheme.titleSmall?.copyWith(
                color: context.colors.onPrimary,
                fontWeight: FontWeight.w700,
              ),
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
        Expanded(
          flex: 2,
          child: OutlinedButton.icon(
            onPressed: onChangeTap,
            icon: Icon(
              Icons.refresh_rounded,
              color: context.colors.primary,
              size: 18,
            ),
            label: Text(s.changeMedia, style: context.textTheme.labelLarge),
            style: OutlinedButton.styleFrom(
              side: BorderSide(color: context.colors.outline),
              padding: const EdgeInsets.symmetric(vertical: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
