import 'dart:async';
import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:m_kemet/src/core/extensions/context_extension.dart';
import 'package:m_kemet/src/core/extensions/sized_box_helper.dart';
import 'package:m_kemet/src/core/theme/color_manager.dart';
import 'package:m_kemet/src/core/widgets/media/full_screen_image_viewer.dart';
import 'package:material_ui/material_ui.dart';

class JobSeekerHeroCard extends StatelessWidget {
  final String name;
  final String? avatar;
  final File? localAvatarFile;
  final String? professionTitle;

  const JobSeekerHeroCard({
    super.key,
    required this.name,
    this.avatar,
    this.localAvatarFile,
    this.professionTitle,
  });

  @override
  Widget build(BuildContext context) {
    final hasLocalAvatar =
        localAvatarFile != null && localAvatarFile!.existsSync();
    final remoteAvatar = avatar?.trim();
    final hasRemoteAvatar = remoteAvatar != null && remoteAvatar.isNotEmpty;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      decoration: BoxDecoration(
        color: context.colors.onPrimary,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: context.colors.outline),
      ),
      child: Row(
        children: [
          GestureDetector(
            onTap: hasLocalAvatar || hasRemoteAvatar
                ? () => unawaited(
                    FullScreenImageViewer.show(
                      context,
                      file: hasLocalAvatar ? localAvatarFile : null,
                      imageUrl: hasRemoteAvatar ? remoteAvatar : null,
                    ),
                  )
                : null,
            child: ClipOval(
              child: Container(
                width: 68,
                height: 68,
                color: context.colors.secondaryContainer,
                child: hasLocalAvatar
                    ? Builder(
                        builder: (context) {
                          final cacheSize =
                              (68 * MediaQuery.devicePixelRatioOf(context))
                                  .round()
                                  .clamp(68, 320);
                          return Image.file(
                            localAvatarFile!,
                            width: 68,
                            height: 68,
                            cacheWidth: cacheSize,
                            cacheHeight: cacheSize,
                            fit: BoxFit.cover,
                          );
                        },
                      )
                    : hasRemoteAvatar
                    ? Builder(
                        builder: (context) {
                          final cacheSize =
                              (68 * MediaQuery.devicePixelRatioOf(context))
                                  .round()
                                  .clamp(68, 320);
                          return CachedNetworkImage(
                            imageUrl: remoteAvatar,
                            width: 68,
                            height: 68,
                            memCacheWidth: cacheSize,
                            memCacheHeight: cacheSize,
                            maxWidthDiskCache: cacheSize,
                            maxHeightDiskCache: cacheSize,
                            fit: BoxFit.cover,
                            placeholder: (context, url) => const Center(
                              child: Icon(
                                Icons.person_rounded,
                                size: 36,
                                color: AppColors.darkNavy,
                              ),
                            ),
                            errorWidget: (context, url, error) => const Center(
                              child: Icon(
                                Icons.person_rounded,
                                size: 36,
                                color: AppColors.darkNavy,
                              ),
                            ),
                          );
                        },
                      )
                    : const Center(
                        child: Icon(
                          Icons.person_rounded,
                          size: 36,
                          color: AppColors.darkNavy,
                        ),
                      ),
              ),
            ),
          ),
          14.szW,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name.isNotEmpty ? name : '—',
                  style: context.textTheme.titleLarge,
                  overflow: TextOverflow.ellipsis,
                ),
                6.szH,
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: context.colors.secondaryContainer,
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Text(
                    professionTitle?.isNotEmpty ?? false
                        ? professionTitle!
                        : S.of(context).candidateDefaultRole,
                    style: context.textTheme.labelMedium,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
