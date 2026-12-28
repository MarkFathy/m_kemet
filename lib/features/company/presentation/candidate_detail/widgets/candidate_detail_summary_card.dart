import 'package:m_kemet/core/extensions/context_extension.dart';
import 'package:m_kemet/core/extensions/sized_box_helper.dart';
import 'package:m_kemet/core/widgets/media/cached_avatar.dart';
import 'package:m_kemet/features/company/presentation/shared/company_display_mapper.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:m_kemet/shared/domain/entities/candidate_entity.dart';
import 'package:material_ui/material_ui.dart';

class CandidateDetailSummaryCard extends StatelessWidget {
  final CandidateEntity candidate;

  const CandidateDetailSummaryCard({super.key, required this.candidate});

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
    decoration: BoxDecoration(
      color: context.colors.onPrimary,
      borderRadius: BorderRadius.circular(12),
      border: Border.all(color: context.colors.outline),
    ),
    child: Row(
      spacing: 16,
      children: [
        CachedAvatar(
          size: 72,
          imageUrl: candidate.photoUrl,
          fallbackIconSize: 36,
          enableFullScreenPreview: true,
        ),
        Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Flexible(
                      child: Text(
                        candidate.name,
                        style: context.textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    if (candidate.isVerified) ...[
                      6.szW,
                      Icon(
                        Icons.verified_rounded,
                        size: 16,
                        color: context.statusColors.success,
                      ),
                    ],
                  ],
                ),
                4.szH,
                Text(
                  candidate.profession,
                  style: context.textTheme.labelLarge?.copyWith(
                    color: context.colors.secondary,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                if (candidate.experienceYears.isNotEmpty) ...[
                  6.szH,
                  Text(
                    '${S.of(context).experienceLabel}: ${candidate.localizedExperience(context)}',
                    style: context.textTheme.bodySmall,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
}
