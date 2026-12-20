import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/services.dart';
import 'package:google_mlkit_document_scanner/google_mlkit_document_scanner.dart';
import 'package:image_picker/image_picker.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:m_kemet/src/core/extensions/context_extension.dart';
import 'package:m_kemet/src/core/utils/document_filter_helper.dart';
import 'package:m_kemet/src/core/widgets/feedback/custom_snack_bar.dart';
import 'package:m_kemet/src/core/widgets/media/crop_image_modal.dart';
import 'package:m_kemet/src/core/widgets/media/image_source_selection_bottom_sheet.dart';
import 'package:m_kemet/src/features/job_seeker/presentation/bloc/job_seeker_profile_bloc.dart';
import 'package:material_ui/material_ui.dart';

Future<void> pickAndUploadImage({
  required BuildContext context,
  required Future<void> Function(File file) uploadFn,
  String? title,
  double? initialAspectRatio,
}) async {
  await ImageSourceSelectionBottomSheet.show(
    context,
    title: title ?? S.of(context).cropPhoto,
    cameraLabel: S.of(context).camera,
    galleryLabel: S.of(context).gallery,
    onSourceSelected: (source) async {
      final picker = ImagePicker();
      XFile? picked;
      try {
        picked = await picker.pickImage(
          source: source,
          imageQuality: 85,
          maxWidth: 1600,
          maxHeight: 1600,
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
      if (picked != null) {
        final originalFile = File(picked.path);
        if (!context.mounted) return;
        var fileToUpload = originalFile;
        try {
          final cropped = await CropImageModal.show(
            context,
            imageFile: originalFile,
            title: title ?? S.of(context).cropPhoto,
            initialAspectRatio: initialAspectRatio,
          );
          if (cropped == null) {
            return;
          }
          fileToUpload = cropped;
        } on Object catch (_) {
          fileToUpload = originalFile;
        }
        await uploadFn(fileToUpload);
      }
    },
  );
}

Future<void> scanAndUploadPassport({
  required BuildContext context,
  required JobSeekerProfileBloc cubit,
  required Future<void> Function(File file) uploadFn,
}) async {
  // If not running on Android (e.g. iOS), fallback to regular image picker with crop
  if (!Platform.isAndroid) {
    await pickAndUploadImage(
      context: context,
      uploadFn: uploadFn,
      title: S.of(context).cropPhoto,
    );
    return;
  }

  final options = DocumentScannerOptions(
    documentFormats: {DocumentFormat.jpeg},
  );
  final documentScanner = DocumentScanner(options: options);

  try {
    final result = await documentScanner.scanDocument();
    final images = result.images;
    if (images != null && images.isNotEmpty) {
      cubit.setPassportUploading();
      final processedPath = await DocumentFilterHelper.processCamScannerImage(
        images.first,
      );
      final file = File(processedPath);
      if (!context.mounted) return;
      try {
        await uploadFn(file);
      } finally {
        // The enhanced copy is a temp file; remove it once uploaded.
        if (processedPath != images.first) {
          await _deleteQuietly(processedPath);
        }
      }
    }
  } on Object catch (e) {
    cubit.resetPassportStatus();
    debugPrint('Error scanning passport: $e');
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            S.of(context).passportScanError,
            style: context.textTheme.titleSmall?.copyWith(color: context.colors.onPrimary, fontWeight: FontWeight.w500),
          ),
          backgroundColor: context.colors.error,
        ),
      );
    }
  } finally {
    await documentScanner.close();
  }
}

Future<void> pickAndUploadPdf({
  required BuildContext context,
  required Future<void> Function(File file) uploadFn,
}) async {
  final pickedFile = await FilePicker.pickFile(
    type: FileType.custom,
    allowedExtensions: ['pdf', 'doc', 'docx'],
  );
  if (pickedFile != null && pickedFile.path != null) {
    final file = File(pickedFile.path!);
    await uploadFn(file);
  }
}

Future<void> _deleteQuietly(String path) async {
  try {
    final file = File(path);
    if (file.existsSync()) {
      await file.delete();
    }
  } on Object catch (_) {}
}
