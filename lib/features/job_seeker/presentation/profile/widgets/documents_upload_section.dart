import 'dart:async';
import 'dart:io';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:m_kemet/core/extensions/context_extension.dart';
import 'package:m_kemet/core/extensions/sized_box_helper.dart';
import 'package:m_kemet/core/widgets/media/image_preview_modal.dart';
import 'package:m_kemet/features/job_seeker/presentation/profile/bloc/job_seeker_profile_bloc.dart';
import 'package:m_kemet/features/job_seeker/presentation/profile/bloc/job_seeker_profile_event.dart';
import 'package:m_kemet/features/job_seeker/presentation/profile/bloc/job_seeker_profile_state.dart';
import 'package:m_kemet/features/job_seeker/presentation/profile/candidate_media_actions.dart';
import 'package:m_kemet/features/job_seeker/presentation/profile/widgets/cv_upload_card.dart';
import 'package:m_kemet/features/job_seeker/presentation/profile/widgets/document_upload_card.dart';
import 'package:m_kemet/features/job_seeker/presentation/profile/widgets/identity_document_type_selector.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:material_ui/material_ui.dart';

class DocumentsUploadSection extends StatelessWidget {
  const DocumentsUploadSection({super.key});

  String? _fileName(String? originalName, String? localPath) {
    if (originalName != null && originalName.isNotEmpty) return originalName;
    if (localPath == null || localPath.isEmpty) return null;
    final sepIndex = localPath.lastIndexOf(RegExp(r'[/\\]'));
    return sepIndex >= 0 ? localPath.substring(sepIndex + 1) : localPath;
  }

  @override
  Widget build(BuildContext context) =>
      BlocBuilder<JobSeekerProfileBloc, JobSeekerProfileState>(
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
          final bloc = context.read<JobSeekerProfileBloc>();
          final s = S.of(context);
          final showNationalId =
              state.identityDocumentChoice ==
                  IdentityDocumentChoice.nationalId ||
              state.identityDocumentChoice == IdentityDocumentChoice.both;
          final showPassport =
              state.identityDocumentChoice == IdentityDocumentChoice.passport ||
              state.identityDocumentChoice == IdentityDocumentChoice.both;

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                s.documentsSectionTitle,
                style: context.textTheme.titleMedium,
              ),
              12.szH,
              DocumentUploadCard(
                title: s.personalPhotoTitle,
                subtitle: s.personalPhotoSubtitle,
                icon: Icons.add_a_photo_outlined,
                isUploaded: state.isPersonalPhotoUploaded,
                isUploading:
                    state.personalPhotoStatus == DocumentUploadStatus.uploading,
                fileName: _fileName(
                  state.uploadedPersonalPhoto?.originalName,
                  state.localPersonalPhotoPath,
                ),
                onUploadTap: () => unawaited(
                  pickAndUploadDocumentImage(
                    context: context,
                    bloc: bloc,
                    slot: CandidateDocumentSlot.personalPhoto,
                    title: s.personalPhotoTitle,
                    initialAspectRatio: 1,
                  ),
                ),
                onPreviewTap: () => unawaited(
                  ImagePreviewModal.show(
                    context,
                    file: state.localPersonalPhotoPath != null
                        ? File(state.localPersonalPhotoPath!)
                        : null,
                    imageUrl:
                        state.uploadedPersonalPhoto?.fileUrl ??
                        state.uploadedPersonalPhoto?.filePath,
                    title: s.personalPhotoTitle,
                    onChange: () => unawaited(
                      pickAndUploadDocumentImage(
                        context: context,
                        bloc: bloc,
                        slot: CandidateDocumentSlot.personalPhoto,
                        title: s.personalPhotoTitle,
                        initialAspectRatio: 1,
                      ),
                    ),
                  ),
                ),
              ),
              12.szH,
              IdentityDocumentTypeSelector(
                selectedChoice: state.identityDocumentChoice,
                onChoiceChanged: (choice) => bloc.add(
                  JobSeekerProfileEvent.identityDocumentChoiceSelected(choice),
                ),
              ),
              12.szH,
              if (showNationalId) ...[
                DocumentUploadCard(
                  title: s.idCardTitle,
                  subtitle: s.idCardSubtitle,
                  icon: Icons.credit_card_rounded,
                  isUploaded: state.isNationalIdUploaded,
                  isUploading:
                      state.nationalIdStatus == DocumentUploadStatus.uploading,
                  fileName: _fileName(
                    state.uploadedNationalId?.originalName,
                    state.localNationalIdPath,
                  ),
                  onUploadTap: () => unawaited(
                    pickAndUploadDocumentImage(
                      context: context,
                      bloc: bloc,
                      slot: CandidateDocumentSlot.nationalId,
                      title: s.idCardTitle,
                      initialAspectRatio: 4 / 3,
                    ),
                  ),
                  onPreviewTap: () => unawaited(
                    ImagePreviewModal.show(
                      context,
                      file: state.localNationalIdPath != null
                          ? File(state.localNationalIdPath!)
                          : null,
                      imageUrl:
                          state.uploadedNationalId?.fileUrl ??
                          state.uploadedNationalId?.filePath,
                      title: s.idCardTitle,
                      onChange: () => unawaited(
                        pickAndUploadDocumentImage(
                          context: context,
                          bloc: bloc,
                          slot: CandidateDocumentSlot.nationalId,
                          title: s.idCardTitle,
                          initialAspectRatio: 4 / 3,
                        ),
                      ),
                    ),
                  ),
                ),
                12.szH,
              ],
              if (showPassport) ...[
                DocumentUploadCard(
                  title: s.passportCopyTitle,
                  icon: Icons.badge_outlined,
                  isUploaded: state.isPassportUploaded,
                  isUploading:
                      state.passportStatus == DocumentUploadStatus.uploading,
                  fileName: _fileName(
                    state.uploadedPassport?.originalName,
                    state.localPassportPath,
                  ),
                  onUploadTap: () => unawaited(
                    scanAndUploadPassportDocument(context: context, bloc: bloc),
                  ),
                  onPreviewTap: () => unawaited(
                    ImagePreviewModal.show(
                      context,
                      file: state.localPassportPath != null
                          ? File(state.localPassportPath!)
                          : null,
                      imageUrl:
                          state.uploadedPassport?.fileUrl ??
                          state.uploadedPassport?.filePath,
                      title: s.passportCopyTitle,
                      onChange: () => unawaited(
                        scanAndUploadPassportDocument(
                          context: context,
                          bloc: bloc,
                        ),
                      ),
                    ),
                  ),
                ),
                12.szH,
              ],
              CvUploadCard(
                isUploaded: state.isCvUploaded,
                isUploading: state.cvStatus == DocumentUploadStatus.uploading,
                fileName: _fileName(
                  state.uploadedCv?.originalName,
                  state.localCvPath,
                ),
                onUploadTap: () => unawaited(
                  pickAndUploadCvDocument(context: context, bloc: bloc),
                ),
              ),
            ],
          );
        },
      );
}
