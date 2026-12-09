import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:image_picker/image_picker.dart';
import 'package:m_kemet/gen/assets.gen.dart';
import 'package:m_kemet/src/core/extensions/context_extension.dart';
import 'package:m_kemet/src/core/widgets/image_source_selection_bottom_sheet.dart';
import 'package:material_ui/material_ui.dart';

class UserAvatarPicker extends StatelessWidget {
  final File? selectedImage;
  final String? imageUrl;
  final VoidCallback? onPickImage;
  final ValueChanged<ImageSource>? onPickImageSource;
  final VoidCallback onRemoveImage;
  final double radius;

  const UserAvatarPicker({
    required this.onRemoveImage,
    super.key,
    this.selectedImage,
    this.imageUrl,
    this.onPickImage,
    this.onPickImageSource,
    this.radius = 72,
  });

  ImageProvider _getImageProvider() {
    if (selectedImage != null) {
      return FileImage(selectedImage!);
    }
    if (imageUrl != null && imageUrl!.isNotEmpty) {
      if (imageUrl!.startsWith('data:image')) {
        try {
          final base64Str = imageUrl!.split(',').last;
          return MemoryImage(base64Decode(base64Str));
        } on Object catch (_) {}
      }
      return NetworkImage(imageUrl!);
    }
    return AssetImage(Assets.pngs.userimage.path);
  }

  @override
  Widget build(BuildContext context) {
    final hasImage =
        selectedImage != null || (imageUrl != null && imageUrl!.isNotEmpty);

    return Center(
      child: Stack(
        children: [
          // Avatar with Sharp Border
          Container(
            padding: const EdgeInsets.all(3),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: context.colors.primary, width: 2.5),
            ),
            child: CircleAvatar(
              radius: radius,
              backgroundColor: context.colors.surfaceContainerHighest,
              backgroundImage: _getImageProvider(),
            ),
          ),
          // + / × button
          Positioned(
            bottom: 4,
            right: 4,
            child: GestureDetector(
              onTap: hasImage
                  ? onRemoveImage
                  : () {
                      if (onPickImageSource != null) {
                        unawaited(
                          ImageSourceSelectionBottomSheet.show(
                            context,
                            onSourceSelected: onPickImageSource!,
                          ),
                        );
                      } else if (onPickImage != null) {
                        unawaited(
                          ImageSourceSelectionBottomSheet.show(
                            context,
                            onSourceSelected: (source) {
                              onPickImage!();
                            },
                          ),
                        );
                      }
                    },
              child: Container(
                padding: const EdgeInsets.all(2),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: context.colors.primary, width: 1.5),
                ),
                child: CircleAvatar(
                  radius: 16,
                  backgroundColor: context.colors.surfaceContainerHighest,
                  child: Icon(
                    hasImage ? Icons.close : Icons.add,
                    color: context.colors.onSurface,
                    size: 20,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
