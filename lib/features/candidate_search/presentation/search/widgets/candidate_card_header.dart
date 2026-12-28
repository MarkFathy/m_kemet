import 'package:m_kemet/core/extensions/context_extension.dart';
import 'package:m_kemet/core/widgets/media/cached_avatar.dart';
import 'package:m_kemet/features/candidate_search/presentation/shared/candidate_display_mapper.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:m_kemet/shared/domain/entities/candidate_entity.dart';
import 'package:material_ui/material_ui.dart';

class CandidateCardHeader extends StatelessWidget {
  final CandidateEntity candidate;
  final VoidCallback onToggleSave;

  const CandidateCardHeader({
    required this.candidate,
    required this.onToggleSave,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    return Row(
      children: [
        CachedAvatar(
          size: 52,
          imageUrl: candidate.photoUrl,
          fallbackIconSize: 28,
          enableFullScreenPreview: true,
          disableFade: true,
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Flexible(
                    child: Text(
                      candidate.name,
                      style: context.textTheme.titleMedium,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  if (candidate.isVerified) ...[
                    const SizedBox(width: 6),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 6,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: context.statusColors.successContainer,
                        borderRadius: const BorderRadius.all(
                          Radius.circular(999),
                        ),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        spacing: 2,
                        children: [
                          Icon(
                            Icons.verified_rounded,
                            size: 12,
                            color: context.statusColors.success,
                          ),
                          Text(
                            candidate.verificationLabel(s),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: context.textTheme.labelSmall?.copyWith(
                              color: context.statusColors.success,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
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
                  '${s.experienceLabel}: ${candidate.experienceText(s)}',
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
          alignment: AlignmentDirectional.centerEnd,
          padding: EdgeInsets.zero,
          constraints: const BoxConstraints(minWidth: 32, minHeight: 40),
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
