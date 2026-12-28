import 'dart:async';
import 'dart:io';
import 'dart:typed_data';

import 'package:crop_your_image/crop_your_image.dart';
import 'package:m_kemet/core/extensions/context_extension.dart';
import 'package:m_kemet/core/theme/color_manager.dart';
import 'package:m_kemet/core/theme/responsive.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:material_ui/material_ui.dart';

class CropImageModal extends StatefulWidget {
  final File imageFile;
  final String? title;
  final double? initialAspectRatio;

  const CropImageModal({
    super.key,
    required this.imageFile,
    this.title,
    this.initialAspectRatio,
  });

  static Future<File?> show(
    BuildContext context, {
    required File imageFile,
    String? title,
    double? initialAspectRatio,
  }) => showDialog<File?>(
    context: context,
    barrierDismissible: false,
    barrierColor: Colors.black.withValues(alpha: 0.9),
    builder: (ctx) => CropImageModal(
      imageFile: imageFile,
      title: title,
      initialAspectRatio: initialAspectRatio,
    ),
  );

  @override
  State<CropImageModal> createState() => _CropImageModalState();
}

class _CropImageModalState extends State<CropImageModal> {
  final _cropController = CropController();
  Uint8List? _imageBytes;
  bool _isCropping = false;
  double? _aspectRatio;

  @override
  void initState() {
    super.initState();
    _aspectRatio = widget.initialAspectRatio;
    unawaited(_loadImageBytes());
  }

  Future<void> _loadImageBytes() async {
    try {
      final bytes = await widget.imageFile.readAsBytes();
      if (mounted) {
        setState(() {
          _imageBytes = bytes;
        });
      }
    } on Object catch (_) {
      if (mounted) {
        Navigator.pop(context);
      }
    }
  }

  void _onCropSuccess(Uint8List croppedBytes) async {
    try {
      final tempDir = Directory.systemTemp;
      // crop_your_image encodes cropped output as PNG bytes by default.
      // Use a matching .png extension so magic bytes and filename always align.
      final tempPath =
          '${tempDir.path}/cropped_${DateTime.now().millisecondsSinceEpoch}.png';
      final croppedFile = await File(tempPath).writeAsBytes(croppedBytes);
      if (mounted) {
        Navigator.pop(context, croppedFile);
      }
    } on Object catch (_) {
      if (mounted) {
        Navigator.pop(context, widget.imageFile);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.sizeOf(context).height;
    final cropHeight = (screenHeight * 0.52).clamp(180.0, 480.0);

    return Dialog(
      insetPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
      backgroundColor: AppColors.midnightNavy,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxWidth: Responsive.modalMaxWidth,
          maxHeight: screenHeight * 0.88,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // ── Header ──────────────────────────────────────────────
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              child: Row(
                children: [
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(
                      Icons.close_rounded,
                      color: Colors.white,
                      size: 22,
                    ),
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(
                      minWidth: 44,
                      minHeight: 44,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      widget.title ?? S.of(context).cropPhoto,
                      style: context.textTheme.titleMedium?.copyWith(
                        color: context.colors.onPrimary,
                        fontWeight: FontWeight.w700,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  // Skip Button (Use without crop)
                  TextButton(
                    onPressed: () => Navigator.pop(context, widget.imageFile),
                    child: Text(
                      S.of(context).skipAction,
                      style: context.textTheme.titleSmall?.copyWith(
                        color: context.colors.onSurfaceVariant,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // ── Cropper Area ─────────────────────────────────────────
            Flexible(
              child: SizedBox(
                height: cropHeight,
                width: double.infinity,
                child: ColoredBox(
                  color: Colors.black,
                  child: _imageBytes == null
                      ? const Center(
                          child: CircularProgressIndicator(
                            color: AppColors.skyBlue,
                          ),
                        )
                      : Crop(
                          image: _imageBytes!,
                          controller: _cropController,
                          aspectRatio: _aspectRatio,
                          onCropped: (result) {
                            if (!mounted) return;
                            setState(() => _isCropping = false);
                            if (result is CropSuccess) {
                              _onCropSuccess(result.croppedImage);
                            } else {
                              // Fallback to original
                              Navigator.pop(context, widget.imageFile);
                            }
                          },
                          baseColor: Colors.black,
                          maskColor: Colors.black.withValues(alpha: 0.7),
                          progressIndicator: const Center(
                            child: CircularProgressIndicator(
                              color: AppColors.skyBlue,
                            ),
                          ),
                        ),
                ),
              ),
            ),

            // ── Aspect Ratio Bar ─────────────────────────────────────
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  spacing: 8,
                  children: [
                    _AspectRatioChip(
                      label: S.of(context).freeAspect,
                      isSelected: _aspectRatio == null,
                      onTap: () => _setAspectRatio(null),
                    ),
                    _AspectRatioChip(
                      label: '1:1',
                      isSelected: _aspectRatio == 1.0,
                      onTap: () => _setAspectRatio(1.0),
                    ),
                    _AspectRatioChip(
                      label: '4:3',
                      isSelected: _aspectRatio == 4 / 3,
                      onTap: () => _setAspectRatio(4 / 3),
                    ),
                    _AspectRatioChip(
                      label: '16:9',
                      isSelected: _aspectRatio == 16 / 9,
                      onTap: () => _setAspectRatio(16 / 9),
                    ),
                  ],
                ),
              ),
            ),

            // ── Bottom Action Button ─────────────────────────────────
            Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(16, 0, 16, 16),
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: _isCropping
                      ? null
                      : () {
                          setState(() => _isCropping = true);
                          _cropController.crop();
                        },
                  icon: _isCropping
                      ? const SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white,
                          ),
                        )
                      : const Icon(
                          Icons.check_rounded,
                          color: Colors.white,
                          size: 20,
                        ),
                  label: Text(
                    _isCropping
                        ? S.of(context).croppingInProgress
                        : S.of(context).confirmCrop,
                    style: context.textTheme.titleSmall?.copyWith(
                      color: context.colors.onPrimary,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: context.colors.primary,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                      side: const BorderSide(
                        color: AppColors.skyBlue,
                        width: 1,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _setAspectRatio(double? ratio) {
    setState(() {
      _aspectRatio = ratio;
      _cropController.aspectRatio = ratio;
    });
  }
}

class _AspectRatioChip extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _AspectRatioChip({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) => InkWell(
    onTap: onTap,
    borderRadius: BorderRadius.circular(10),
    child: Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
      decoration: BoxDecoration(
        color: isSelected ? context.colors.primary : AppColors.darkModalHeader,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: isSelected
              ? context.colors.tertiary
              : AppColors.darkModalBorder,
          width: 1.2,
        ),
      ),
      child: Text(
        label,
        style: context.textTheme.labelLarge?.copyWith(
          color: isSelected ? Colors.white : AppColors.lightGrey,
        ),
      ),
    ),
  );
}
