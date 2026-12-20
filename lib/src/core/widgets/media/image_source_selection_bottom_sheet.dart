import 'package:image_picker/image_picker.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:m_kemet/src/core/extensions/context_extension.dart';
import 'package:m_kemet/src/core/extensions/sized_box_helper.dart';
import 'package:m_kemet/src/core/theme/color_manager.dart';
import 'package:material_ui/material_ui.dart';

class ImageSourceSelectionBottomSheet extends StatelessWidget {
  final ValueChanged<ImageSource> onSourceSelected;
  final String? title;
  final String? cameraLabel;
  final String? galleryLabel;
  final IconData? cameraIcon;
  final IconData? galleryIcon;

  const ImageSourceSelectionBottomSheet({
    required this.onSourceSelected,
    this.title,
    this.cameraLabel,
    this.galleryLabel,
    this.cameraIcon,
    this.galleryIcon,
    super.key,
  });

  static Future<void> show(
    BuildContext context, {
    required ValueChanged<ImageSource> onSourceSelected,
    String? title,
    String? cameraLabel,
    String? galleryLabel,
    IconData? cameraIcon,
    IconData? galleryIcon,
  }) => showModalBottomSheet(
    context: context,
    backgroundColor: context.colors.onPrimary,
    isScrollControlled: true,
    builder: (_) => ImageSourceSelectionBottomSheet(
      onSourceSelected: onSourceSelected,
      title: title,
      cameraLabel: cameraLabel,
      galleryLabel: galleryLabel,
      cameraIcon: cameraIcon,
      galleryIcon: galleryIcon,
    ),
  );

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return SafeArea(
      top: false,
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // ── Drag Handle Pill ─────────────────────────────────────
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: AppColors.switchActiveTrack,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            16.szH,

            // ── Title ────────────────────────────────────────────────
            Text(
              title ?? S.of(context).chooseImageSourceTitle,
              textAlign: TextAlign.center,
              style: theme.textTheme.titleLarge?.copyWith(fontSize: 18),
            ),
            20.szH,

            // ── Options Row (Camera & Gallery) ───────────────────────
            Row(
              children: [
                // ── Camera Option ─────────────────────────────────────
                Expanded(
                  child: InkWell(
                    onTap: () {
                      Navigator.pop(context);
                      onSourceSelected(ImageSource.camera);
                    },
                    borderRadius: BorderRadius.circular(14),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        vertical: 18,
                        horizontal: 8,
                      ),
                      decoration: BoxDecoration(
                        color: context.colors.surface,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: colors.outline, width: 1.5),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            width: 52,
                            height: 52,
                            decoration: const BoxDecoration(
                              color: AppColors.softBlueBg,
                              shape: BoxShape.circle,
                            ),
                            child: Icon(
                              cameraIcon ?? Icons.camera_alt_rounded,
                              size: 26,
                              color: colors.primary,
                            ),
                          ),
                          10.szH,
                          Text(
                            cameraLabel ?? S.of(context).camera,
                            textAlign: TextAlign.center,
                            style: theme.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                16.szW,

                // ── Gallery Option ────────────────────────────────────
                Expanded(
                  child: InkWell(
                    onTap: () {
                      Navigator.pop(context);
                      onSourceSelected(ImageSource.gallery);
                    },
                    borderRadius: BorderRadius.circular(14),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        vertical: 18,
                        horizontal: 8,
                      ),
                      decoration: BoxDecoration(
                        color: context.colors.surface,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: colors.outline, width: 1.5),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            width: 52,
                            height: 52,
                            decoration: const BoxDecoration(
                              color: AppColors.chipBg,
                              shape: BoxShape.circle,
                            ),
                            child: Icon(
                              galleryIcon ?? Icons.photo_library_rounded,
                              size: 26,
                              color: colors.secondary,
                            ),
                          ),
                          10.szH,
                          Text(
                            galleryLabel ?? S.of(context).gallery,
                            textAlign: TextAlign.center,
                            style: theme.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
            20.szH,
          ],
        ),
      ),
    );
  }
}
