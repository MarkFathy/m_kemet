import 'dart:async';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:m_kemet/src/core/extensions/context_extension.dart';
import 'package:m_kemet/src/core/theme/color_manager.dart';
import 'package:m_kemet/src/core/widgets/media/full_screen_image_viewer.dart';
import 'package:m_kemet/src/features/company/domain/entities/candidate_entity.dart';
import 'package:material_ui/material_ui.dart';

class CandidateCardHeader extends StatelessWidget {
  final CandidateEntity candidate;
  final VoidCallback onToggleSave;

  const CandidateCardHeader({
    super.key,
    required this.candidate,
    required this.onToggleSave,
  });

  static final RegExp _numericExperiencePattern = RegExp(r'^\d+([.,]\d+)?$');

  static const Widget _avatarFallback = DecoratedBox(
    decoration: BoxDecoration(
      color: AppColors.softBlueBg,
      shape: BoxShape.circle,
    ),
    child: Center(
      child: Icon(
        Icons.person_rounded,
        size: 28,
        color: AppColors.darkNavy,
      ),
    ),
  );

  String _experienceText(S s) {
    final raw = candidate.experienceYears.trim();
    final isNumeric = _numericExperiencePattern.hasMatch(raw);
    return isNumeric ? '$raw ${s.yearsOld}' : raw;
  }

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    return Row(
      children: [
        GestureDetector(
          onTap: candidate.photoUrl.isNotEmpty
              ? () => unawaited(
                  FullScreenImageViewer.show(
                    context,
                    imageUrl: candidate.photoUrl,
                  ),
                )
              : null,
          child: SizedBox(
            width: 52,
            height: 52,
            child: candidate.photoUrl.isNotEmpty
                ? CachedNetworkImage(
                    imageUrl: candidate.photoUrl,
                    width: 52,
                    height: 52,
                    memCacheWidth: 156,
                    memCacheHeight: 156,
                    maxWidthDiskCache: 156,
                    maxHeightDiskCache: 156,
                    fadeInDuration: Duration.zero,
                    fadeOutDuration: Duration.zero,
                    placeholderFadeInDuration: Duration.zero,
                    imageBuilder: (context, imageProvider) => DecoratedBox(
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        image: DecorationImage(
                          image: imageProvider,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    placeholder: (context, url) => _avatarFallback,
                    errorWidget: (context, url, error) => _avatarFallback,
                  )
                : _avatarFallback,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    flex: 2,
                    child: Text(
                      candidate.name,
                      style: context.textTheme.titleMedium,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  const SizedBox(width: 6),
                  if (candidate.isVerified)
                    Flexible(
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 6,
                          vertical: 2,
                        ),
                        decoration: const BoxDecoration(
                          color: AppColors.successBg,
                          borderRadius: BorderRadius.all(Radius.circular(999)),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(
                              Icons.verified_rounded,
                              size: 12,
                              color: AppColors.successGreen,
                            ),
                            const SizedBox(width: 2),
                            Flexible(
                              child: Text(
                                candidate.verificationBadge.isNotEmpty
                                    ? candidate.verificationBadge
                                    : s.verifiedBadge,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: context.textTheme.labelSmall?.copyWith(
                                  color: context.statusColors.success,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                candidate.profession,
                style: context.textTheme.labelLarge?.copyWith(
                  color: context.colors.secondary,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              if (candidate.experienceYears.isNotEmpty &&
                  candidate.experienceYears != '0') ...[
                const SizedBox(height: 4),
                Text(
                  '${s.experienceLabel}: ${_experienceText(s)}',
                  style: context.textTheme.bodySmall,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ],
          ),
        ),
        IconButton(
          onPressed: onToggleSave,
          padding: EdgeInsets.zero,
          constraints: const BoxConstraints(minWidth: 40, minHeight: 40),
          icon: Icon(
            candidate.isSaved
                ? Icons.bookmark_rounded
                : Icons.bookmark_border_rounded,
            color: candidate.isSaved
                ? context.statusColors.warning
                : context.colors.onSurfaceVariant,
            size: 22,
          ),
        ),
      ],
    );
  }
}
