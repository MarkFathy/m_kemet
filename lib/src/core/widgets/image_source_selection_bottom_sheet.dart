import 'package:image_picker/image_picker.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:m_kemet/src/config/res/color_manager.dart';
import 'package:m_kemet/src/config/res/font_manager.dart';
import 'package:m_kemet/src/config/res/text_style_extensions.dart';
import 'package:m_kemet/src/core/extensions/sized_box_helper.dart';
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
    backgroundColor: Colors.white,
    isScrollControlled: true,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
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
  Widget build(BuildContext context) => SafeArea(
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
              color: const Color(0xFFCBD5E1),
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          16.szH,

          // ── Title ────────────────────────────────────────────────
          Text(
            title ?? S.of(context).chooseImageSourceTitle,
            textAlign: TextAlign.center,
            style: getTextStyle().darkNavy.w700.s18,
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
                      color: const Color(0xFFF8FAFC),
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(
                        color: const Color(0xFFE2E8F0),
                        width: 1.5,
                      ),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          width: 52,
                          height: 52,
                          decoration: const BoxDecoration(
                            color: Color(0xFFD0E8FF),
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            cameraIcon ?? Icons.camera_alt_rounded,
                            size: 26,
                            color: AppColors.darkNavy,
                          ),
                        ),
                        10.szH,
                        Text(
                          cameraLabel ?? S.of(context).camera,
                          textAlign: TextAlign.center,
                          style: getTextStyle().darkNavy.w700.s16,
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
                      color: const Color(0xFFF8FAFC),
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(
                        color: const Color(0xFFE2E8F0),
                        width: 1.5,
                      ),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          width: 52,
                          height: 52,
                          decoration: const BoxDecoration(
                            color: Color(0xFFE0E7FF),
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            galleryIcon ?? Icons.photo_library_rounded,
                            size: 26,
                            color: AppColors.steelBlue,
                          ),
                        ),
                        10.szH,
                        Text(
                          galleryLabel ?? S.of(context).gallery,
                          textAlign: TextAlign.center,
                          style: getTextStyle().darkNavy.w700.s16,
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
