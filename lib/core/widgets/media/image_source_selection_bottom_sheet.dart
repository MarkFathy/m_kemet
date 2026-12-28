import 'package:image_picker/image_picker.dart';
import 'package:m_kemet/core/extensions/context_extension.dart';
import 'package:m_kemet/core/extensions/sized_box_helper.dart';
import 'package:m_kemet/core/widgets/sheets/bottom_sheet_drag_handle.dart';
import 'package:m_kemet/generated/l10n.dart';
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
    final s = S.of(context);
    final colors = context.colors;

    return SafeArea(
      top: false,
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const BottomSheetDragHandle(),
            16.szH,
            Text(
              title ?? s.chooseImageSourceTitle,
              textAlign: TextAlign.center,
              style: context.textTheme.titleLarge,
            ),
            20.szH,
            Row(
              spacing: 16,
              children: [
                Expanded(
                  child: _ImageSourceOptionTile(
                    icon: cameraIcon ?? Icons.camera_alt_rounded,
                    iconBgColor: colors.secondaryContainer,
                    iconColor: colors.primary,
                    label: cameraLabel ?? s.camera,
                    onTap: () {
                      Navigator.pop(context);
                      onSourceSelected(ImageSource.camera);
                    },
                  ),
                ),
                Expanded(
                  child: _ImageSourceOptionTile(
                    icon: galleryIcon ?? Icons.photo_library_rounded,
                    iconBgColor: colors.surfaceContainerHighest,
                    iconColor: colors.secondary,
                    label: galleryLabel ?? s.gallery,
                    onTap: () {
                      Navigator.pop(context);
                      onSourceSelected(ImageSource.gallery);
                    },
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

class _ImageSourceOptionTile extends StatelessWidget {
  final IconData icon;
  final Color iconBgColor;
  final Color iconColor;
  final String label;
  final VoidCallback onTap;

  const _ImageSourceOptionTile({
    required this.icon,
    required this.iconBgColor,
    required this.iconColor,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) => InkWell(
    onTap: onTap,
    borderRadius: BorderRadius.circular(14),
    child: Container(
      padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 8),
      decoration: BoxDecoration(
        color: context.colors.surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: context.colors.outline, width: 1.5),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        spacing: 10,
        children: [
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              color: iconBgColor,
              shape: BoxShape.circle,
            ),
            child: Icon(icon, size: 26, color: iconColor),
          ),
          Text(
            label,
            textAlign: TextAlign.center,
            style: context.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    ),
  );
}
