import 'dart:async';
import 'dart:io';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:m_kemet/src/config/res/color_manager.dart';
import 'package:m_kemet/src/config/res/font_manager.dart';
import 'package:m_kemet/src/config/res/text_style_extensions.dart';
import 'package:m_kemet/src/core/extensions/sized_box_helper.dart';
import 'package:m_kemet/src/core/widgets/image_preview_modal.dart';
import 'package:m_kemet/src/features/job_seeker/presentation/bloc/job_seeker_profile_bloc.dart';
import 'package:m_kemet/src/features/job_seeker/presentation/bloc/job_seeker_profile_state.dart';
import 'package:m_kemet/src/features/job_seeker/presentation/widgets/profile_setup/document_picker_actions.dart';
import 'package:m_kemet/src/features/job_seeker/presentation/widgets/profile_setup/document_upload_cards.dart';
import 'package:m_kemet/src/features/job_seeker/presentation/widgets/profile_setup/identity_document_type_selector.dart';
import 'package:material_ui/material_ui.dart';

class DocumentsUploadSection extends StatelessWidget {
  const DocumentsUploadSection({super.key});

  @override
  Widget build(
    BuildContext context,
  ) => BlocBuilder<JobSeekerProfileBloc, JobSeekerProfileState>(
    buildWhen: (previous, current) =>
        previous.identityDocumentChoice != current.identityDocumentChoice ||
        previous.personalPhotoStatus != current.personalPhotoStatus ||
        previous.nationalIdStatus != current.nationalIdStatus ||
        previous.passportStatus != current.passportStatus ||
        previous.cvStatus != current.cvStatus ||
        previous.uploadedPersonalPhoto != current.uploadedPersonalPhoto ||
        previous.uploadedNationalId != current.uploadedNationalId ||
        previous.uploadedPassport != current.uploadedPassport ||
        previous.uploadedCv != current.uploadedCv ||
        previous.localPersonalPhotoPath != current.localPersonalPhotoPath ||
        previous.localNationalIdPath != current.localNationalIdPath ||
        previous.localPassportPath != current.localPassportPath ||
        previous.localCvPath != current.localCvPath,
    builder: (context, state) {
      final cubit = context.read<JobSeekerProfileBloc>();

      final isPersonalPhotoUploaded = state.isPersonalPhotoUploaded;
      final isPersonalPhotoUploading =
          state.personalPhotoStatus == DocumentUploadStatus.uploading;

      final isNationalIdUploaded = state.isNationalIdUploaded;
      final isNationalIdUploading =
          state.nationalIdStatus == DocumentUploadStatus.uploading;

      final isPassportUploaded = state.isPassportUploaded;
      final isPassportUploading =
          state.passportStatus == DocumentUploadStatus.uploading;

      final isCvUploaded = state.isCvUploaded;
      final isCvUploading = state.cvStatus == DocumentUploadStatus.uploading;

      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            S.of(context).documentsSectionTitle,
            style: getTextStyle().darkNavy.w600.s16,
          ),

          12.szH,

          // Item 1: Personal Photo
          buildDocumentUploadCard(
            context: context,
            title: S.of(context).personalPhotoTitle,
            subtitle: S.of(context).personalPhotoSubtitle,
            icon: Icons.add_a_photo_outlined,
            iconBgColor: AppColors.softBlueBg,
            isUploaded: isPersonalPhotoUploaded,
            isUploading: isPersonalPhotoUploading,
            fileName:
                state.uploadedPersonalPhoto?.originalName ??
                state.localPersonalPhotoPath
                    ?.split(Platform.pathSeparator)
                    .last,
            onUploadTap: () => pickAndUploadImage(
              context: context,
              uploadFn: cubit.uploadPersonalPhoto,
              title: S.of(context).personalPhotoTitle,
              initialAspectRatio: 1.0,
            ),
            onPreviewTap: () {
              final file = state.localPersonalPhotoPath != null
                  ? File(state.localPersonalPhotoPath!)
                  : null;
              final url =
                  state.uploadedPersonalPhoto?.fileUrl ??
                  state.uploadedPersonalPhoto?.filePath;
              unawaited(
                ImagePreviewModal.show(
                  context,
                  file: file,
                  imageUrl: url,
                  title: S.of(context).personalPhotoTitle,
                  onChange: () => pickAndUploadImage(
                    context: context,
                    uploadFn: cubit.uploadPersonalPhoto,
                    title: S.of(context).personalPhotoTitle,
                    initialAspectRatio: 1.0,
                  ),
                ),
              );
            },
          ),

          12.szH,

          // Identity Document Choice Selector
          IdentityDocumentTypeSelector(
            selectedChoice: state.identityDocumentChoice,
            onChoiceChanged: cubit.selectIdentityDocumentChoice,
          ),

          12.szH,

          // Item 2: National ID Card (visible if choice is nationalId or both)
          if (state.identityDocumentChoice ==
                  IdentityDocumentChoice.nationalId ||
              state.identityDocumentChoice == IdentityDocumentChoice.both) ...[
            buildDocumentUploadCard(
              context: context,
              title: S.of(context).idCardTitle,
              subtitle: S.of(context).idCardSubtitle,
              icon: Icons.credit_card_rounded,
              iconBgColor: AppColors.softBlueBg,
              isUploaded: isNationalIdUploaded,
              isUploading: isNationalIdUploading,
              fileName:
                  state.uploadedNationalId?.originalName ??
                  state.localNationalIdPath?.split(Platform.pathSeparator).last,
              onUploadTap: () => pickAndUploadImage(
                context: context,
                uploadFn: cubit.uploadNationalId,
                title: S.of(context).idCardTitle,
                initialAspectRatio: 4 / 3,
              ),
              onPreviewTap: () {
                final file = state.localNationalIdPath != null
                    ? File(state.localNationalIdPath!)
                    : null;
                final url =
                    state.uploadedNationalId?.fileUrl ??
                    state.uploadedNationalId?.filePath;
                unawaited(
                  ImagePreviewModal.show(
                    context,
                    file: file,
                    imageUrl: url,
                    title: S.of(context).idCardTitle,
                    onChange: () => pickAndUploadImage(
                      context: context,
                      uploadFn: cubit.uploadNationalId,
                      title: S.of(context).idCardTitle,
                      initialAspectRatio: 4 / 3,
                    ),
                  ),
                );
              },
            ),
            12.szH,
          ],

          // Item 3: Passport Copy Card (visible if choice is passport or both)
          if (state.identityDocumentChoice == IdentityDocumentChoice.passport ||
              state.identityDocumentChoice == IdentityDocumentChoice.both) ...[
            buildDocumentUploadCard(
              context: context,
              title: S.of(context).passportCopyTitle,
              icon: Icons.badge_outlined,
              iconBgColor: AppColors.softBlueBg,
              isUploaded: isPassportUploaded,
              isUploading: isPassportUploading,
              fileName:
                  state.uploadedPassport?.originalName ??
                  state.localPassportPath?.split(Platform.pathSeparator).last,
              onUploadTap: () => scanAndUploadPassport(
                context: context,
                cubit: cubit,
                uploadFn: cubit.uploadPassport,
              ),
              onPreviewTap: () {
                final file = state.localPassportPath != null
                    ? File(state.localPassportPath!)
                    : null;
                final url =
                    state.uploadedPassport?.fileUrl ??
                    state.uploadedPassport?.filePath;
                unawaited(
                  ImagePreviewModal.show(
                    context,
                    file: file,
                    imageUrl: url,
                    title: S.of(context).passportCopyTitle,
                    onChange: () => scanAndUploadPassport(
                      context: context,
                      cubit: cubit,
                      uploadFn: cubit.uploadPassport,
                    ),
                  ),
                );
              },
            ),
            12.szH,
          ],

          // Item 4: CV Upload Dropzone
          buildCvUploadCard(
            context: context,
            isUploaded: isCvUploaded,
            isUploading: isCvUploading,
            fileName:
                state.uploadedCv?.originalName ??
                state.localCvPath?.split(Platform.pathSeparator).last,
            onUploadTap: () =>
                pickAndUploadPdf(context: context, uploadFn: cubit.uploadCv),
          ),
        ],
      );
    },
  );
}
